# ComfyUI MCP Server - Docker image
FROM python:3.14-slim

WORKDIR /app

# Install dependencies (exclude optional test deps for smaller image)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY server.py comfyui_client.py asset_processor.py ./
COPY managers/ managers/
COPY models/ models/
COPY tools/ tools/
COPY workflows/ workflows/

# MCP streamable-http port
EXPOSE 9000

# Listen on all interfaces so containers/clients can connect
ENV COMFY_MCP_HOST=0.0.0.0
ENV COMFY_MCP_PORT=9000

# Run the server (streamable-http mode when no --stdio)
CMD ["python", "server.py"]
