# Docfork MCP Docker Mirror

This repository hosts a GitHub Actions pipeline designed to automatically build and provide a Docker image for the [docfork-mcp](https://github.com/docfork/docfork-mcp) project.

## Purpose
The upstream `docfork-mcp` repository does not publish Docker images to a container registry. This project bridges that gap by:
1.  Checking out the latest code from `docfork/docfork-mcp`.
2.  Building the Docker image using the Dockerfile present in that repository.
3.  Publishing the ready-to-use image to this repository's GitHub Container Registry (GHCR).

## Usage

### Pulling the Image
You can pull the latest image built by this pipeline using:

```bash
docker pull ghcr.io/<your-username>/<your-repo-name>:latest
```
*(Replace `<your-username>`, `<your-repo-name>` with this repository's details)*

### triggers
The pipeline is configured to run:
- **Daily**: Automatically checks for updates and rebuilds.
- **Manually**: Can be triggered manually from the "Actions" tab if an immediate update is needed.
