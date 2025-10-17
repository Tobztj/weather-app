#!/bin/bash

if command -v uv &> /dev/null; then
    echo "Updating uv to the latest version..."
    uv upgrade
    echo "uv updated successfully!"
else
    echo "uv is not installed, installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    echo "uv installed successfully!"
    # Verify installation
    uv --version
fi