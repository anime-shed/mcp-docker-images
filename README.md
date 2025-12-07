# MCP Docker Builds

This repository hosts a GitHub Actions pipeline that automatically builds and publishes Docker images for various MCP (Model Context Protocol) servers.

## Images Provided
Currently, this pipeline builds the following images:

| Image | Source Description | Tag |
|-------|--------------------|-----|
| **docfork** | Mirror of [docfork/docfork-mcp](https://github.com/docfork/docfork-mcp) | `latest` |
| **context7** | Custom build for Context7 MCP | `latest` |

## Usage
These images are published to the GitHub Container Registry (GHCR) under the owner's namespace.

### Pulling the Images
```bash
# Docfork
docker pull ghcr.io/<your-username>/docfork:latest

# Context7
docker pull ghcr.io/<your-username>/context7:latest
```

## Configuration
The pipeline relies on local Dockerfiles present in this repository:
- `docfork.dockerfile`
- `context7.dockerfile`

**Triggers**:
- **Weekly**: Rebuilds every week on Sunday at 00:00 UTC.
- **Manual**: Can be triggered via the GitHub Actions UI.
- **Push**: Rebuilds on push to main branch.
