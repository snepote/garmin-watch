---
name: run-tests
description: Compile and run the unit test suite
user_invocable: true
---

# Run Tests

Compile and run the Connect IQ unit tests.

## Steps

1. Run `./scripts/test.sh` (default device: `fr970`).
2. Parse the output for pass/fail counts.
3. If any test fails:
   - Read the failing test source in `tests/source/`.
   - Read the corresponding app source in `source/`.
   - Diagnose the failure.
4. Report a summary: total, passed, failed, with details for failures.
