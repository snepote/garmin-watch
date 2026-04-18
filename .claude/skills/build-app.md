---
name: build-app
description: Build the Garmin app for a specific device
user_invocable: true
---

# Build App

Build the Garmin Connect IQ app.

## Steps

1. Ask the user which device to target if not specified (default: `fr970`).
2. Run `./scripts/build.sh <device>`.
3. If the build fails, read the error output and the offending source files, then fix the issues.
4. Re-run the build to confirm the fix.
5. Report the result.
