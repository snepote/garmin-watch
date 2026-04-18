#!/usr/bin/env bash
set -euo pipefail

# Run unit tests via the Connect IQ test harness.
# Usage: ./scripts/test.sh [device] [key_path]

DEVICE="${1:-fr970}"
KEY="${2:-$HOME/.garmin/developer_key.der}"
OUT_DIR="build"

mkdir -p "$OUT_DIR"

echo "Compiling tests for device: $DEVICE"

monkeyc \
  -f tests/monkey.jungle \
  -d "$DEVICE" \
  -o "$OUT_DIR/GarminWatchTests.prg" \
  -y "$KEY" \
  -t \
  -w

echo "Running tests..."

connectiq &
sleep 2

monkeydo "$OUT_DIR/GarminWatchTests.prg" "$DEVICE" -t

echo "Tests complete."
