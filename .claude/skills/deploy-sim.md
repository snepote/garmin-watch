---
name: deploy-sim
description: Build and launch the app in the Connect IQ simulator
user_invocable: true
---

# Deploy to Simulator

Build the app and launch it in the Connect IQ simulator.

## Steps

1. Ask the user which device to simulate if not specified (default: `fr970`).
2. Run `./scripts/sim.sh <device>`.
3. If the build fails, diagnose and fix the issue before re-launching.
4. Report that the simulator is running.
