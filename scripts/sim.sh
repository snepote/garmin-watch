#!/usr/bin/env bash
set -euo pipefail

# Launch the app in the Connect IQ simulator.
# Usage: ./scripts/sim.sh [device] [key_path]

DEVICE="${1:-fr970}"
KEY="${2:-$HOME/.garmin/developer_key.der}"
OUT_DIR="build"

# Build first
./scripts/build.sh "$DEVICE" "$KEY"

echo "Launching simulator for $DEVICE..."

connectiq &
sleep 2

monkeydo "$OUT_DIR/GarminWatch.prg" "$DEVICE"
