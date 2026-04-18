---
name: add-test
description: Add a new unit test for a Monkey C function or class
user_invocable: true
---

# Add Test

Add a unit test for a specified function or class.

## Steps

1. Read the target function or class in `source/`.
2. Identify testable behaviors — return values, state changes, edge cases.
3. Create or update a test file in `tests/source/` following the naming convention `<ClassName>Test.mc`.
4. Write test functions using the `(:test)` annotation and `Toybox.Test` assertions:
   - `Test.assertEqual(actual, expected)` for value checks.
   - `Test.assert(condition)` for boolean checks.
   - Each test function takes `logger as Test.Logger` and returns `Boolean`.
5. Run the tests with `./scripts/test.sh` to verify they pass.
