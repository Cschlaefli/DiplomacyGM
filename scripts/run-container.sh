#!/usr/bin/env bash

set -euo pipefail

# Build the Docker image
podman build -t diplomacy-gm:latest .

# Remove any existing container with the same name
podman rm -f diplomacy-gm-container || true

# Check if a config.toml file exists in the current directory, error if not
if [ ! -f "$(pwd)/config.toml" ]; then
    echo "Error: config.toml file not found in the current directory."
    echo "Please create a config.toml file with the necessary configuration and try again."
    exit 1
fi

# Run the Docker container
podman run -d --name diplomacy-gm-container \
    -v "$(pwd)/config.toml:/app/config.toml:Z" \
    -p 8000:8000 \
    diplomacy-gm:latest