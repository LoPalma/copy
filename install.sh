#!/bin/bash
set -e

INSTALL_PATH="/usr/local/bin/copy"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [[ ! -f "$SCRIPT_DIR/copy" ]]; then
    echo "Error: copy script not found in $SCRIPT_DIR"
    exit 1
fi

if [[ $EUID -ne 0 ]]; then
    echo "This installer needs root privileges."
    echo "Re-run with sudo."
    exit 1
fi

install -m 0755 "$SCRIPT_DIR/copy" "$INSTALL_PATH"

echo "copy installed to $INSTALL_PATH"
