FROM oven/bun:alpine

WORKDIR /app

# Install the latest version globally
RUN bun install -g @upstash/context7-mcp

# Set default environment variables for HTTP mode
ENV MCP_TRANSPORT=streamable-http
ENV PORT=3000

# Expose HTTP port
EXPOSE 3000

# Default command to run the server
CMD ["context7-mcp"]