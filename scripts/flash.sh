#!/usr/bin/env bash
# Build (if needed) and flash the firmware to an attached ST-Link.
# Usage: scripts/flash.sh
#
# Requires the container to have USB access to the ST-Link. On Linux this
# works out of the box with --privileged; on macOS/Windows, USB passthrough
# to containers is limited, so running st-flash/openocd on the host may be
# necessary instead (see README.md).
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/lib.sh"

ensure_image

BIN_PATH="build/${TARGET:-f030-hithere}.bin"

if [ ! -f "$PROJECT_ROOT/$BIN_PATH" ]; then
    echo "$BIN_PATH not found, building first..."
    "$SCRIPT_DIR/build.sh"
fi

docker run --rm --privileged -v "$PROJECT_ROOT:/workspace" --entrypoint st-flash \
    "$IMAGE_NAME" write "$BIN_PATH" 0x8000000
