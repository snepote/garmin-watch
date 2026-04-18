# Garmin Watch App — Claude Code Guide

## Project overview

A Garmin Connect IQ watch app written in Monkey C. Primary target device: Forerunner 970.

## Language & SDK

- **Language**: Monkey C (`.mc` files)
- **SDK**: Garmin Connect IQ SDK 3.1+
- **Build system**: `monkey.jungle` config files compiled with `monkeyc`

## Project structure

```
source/             Monkey C application source
resources/          XML layouts, strings, menus, drawables, bitmaps, fonts
tests/              Unit test project (separate jungle/manifest)
tests/source/       Test files using (:test) annotation
scripts/            Shell scripts for build, test, simulator
.claude/agents/     Claude Code agent definitions
.claude/skills/     Claude Code skill definitions
```

## Build commands

```bash
./scripts/build.sh [device] [key_path]   # Build (default: fr970)
./scripts/test.sh [device] [key_path]    # Compile & run tests
./scripts/sim.sh [device] [key_path]     # Build & launch simulator
```

Default device is `fr970`. Default key path is `~/.garmin/developer_key.der`.

## Testing conventions

- Tests live in `tests/source/` with naming `<ClassName>Test.mc`.
- Use `(:test)` annotation on test functions.
- Test functions take `logger as Test.Logger` and return `Boolean`.
- Use `Test.assertEqual(actual, expected)` and `Test.assert(condition)`.
- Keep business logic in `DataModel.mc` (no UI imports) so it's directly testable.
- The `:test` annotation is auto-excluded from production builds.

## Key constraints

- **Memory**: Connect IQ devices have 28-124 KB. Minimize allocations.
- **No exceptions**: Monkey C has no try/catch. Guard against null and division by zero.
- **Device variance**: Not all APIs are available on all devices. Check `minSdkVersion`.
- **Typed signatures**: Use type annotations on all new function signatures.

## Code style

- Class names: PascalCase
- Function/variable names: camelCase
- Constants: UPPER_SNAKE_CASE
- One class per file, filename matches class name
