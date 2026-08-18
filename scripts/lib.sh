#!/usr/bin/env bash
# Shared helpers for the scripts in this directory.

IMAGE_NAME="f030-hithere-builder"

# Repo root, regardless of where the script is invoked from.
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

ensure_image() {
    if ! docker image inspect "$IMAGE_NAME" >/dev/null 2>&1; then
        echo "Docker image '$IMAGE_NAME' not found, building it..."
        docker build -t "$IMAGE_NAME" "$PROJECT_ROOT"
    fi
}
