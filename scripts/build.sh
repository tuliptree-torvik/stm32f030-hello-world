#!/usr/bin/env bash
# Build the firmware inside the Docker toolchain image.
# Usage: scripts/build.sh [make args...]
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/lib.sh"

ensure_image

docker run --rm -v "$PROJECT_ROOT:/workspace" "$IMAGE_NAME" "$@"
