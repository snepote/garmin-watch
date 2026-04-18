#!/usr/bin/env bash
set -euo pipefail

# Build the Garmin Connect IQ app.
# Usage: ./scripts/build.sh [device] [key_path]
#   device   — target device id (default: fr970)
#   key_path — path to developer_key.der

DEVICE="${1:-fr970}"
KEY="${2:-$HOME/.garmin/developer_key.der}"
OUT_DIR="build"

mkdir -p "$OUT_DIR"

echo "Building for device: $DEVICE"

monkeyc \
  -f monkey.jungle \
  -d "$DEVICE" \
  -o "$OUT_DIR/GarminWatch.prg" \
  -y "$KEY" \
  -w

echo "Build complete: $OUT_DIR/GarminWatch.prg"
