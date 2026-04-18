# Garmin Watch App

A skeleton project for building Garmin Connect IQ watch apps with [Claude Code](https://claude.ai/code). Written in Monkey C, targeting the **Forerunner 970** and other modern Garmin devices.

## Prerequisites

### 1. Connect IQ SDK Manager

Download from [developer.garmin.com/connect-iq/sdk](https://developer.garmin.com/connect-iq/sdk). Install the latest SDK and at least the Forerunner 970 device profile. Verify the install:

```bash
monkeyc --version
```

### 2. Developer key

Generate one via the SDK Manager. It produces a `developer_key.der` file used to sign builds. Store it at `~/.garmin/developer_key.der` (the scripts default to this path), or pass a custom path as the second argument.

### 3. VS Code with the Monkey C extension (optional)

The [Monkey C extension](https://marketplace.visualstudio.com/items?itemName=garmin.monkey-c) by Garmin provides simulator integration, build commands, and syntax highlighting. Claude Code works in the terminal alongside VS Code.

## Project structure

```
source/                  Application source (Monkey C)
  GarminWatchApp.mc       App entry point (extends AppBase)
  GarminWatchView.mc      Main view (extends View)
  GarminWatchDelegate.mc  Input handling (extends BehaviorDelegate)
  DataModel.mc            Business logic (UI-free, fully testable)

resources/               XML resource files
  layouts/layout.xml      View layout definition
  strings/strings.xml     Localized strings
  menus/menus.xml         Menu structure
  drawables/drawable.xml  Drawable resources (app icon, etc.)
  bitmaps/                Image assets
  fonts/                  Custom fonts

tests/                   Unit test project
  source/                 Test files ((:test) annotated)
  monkey.jungle           Test build config
  manifest.xml            Test manifest

scripts/                 Build & run automation
  build.sh                Compile the app
  test.sh                 Compile & run unit tests
  sim.sh                  Build & launch in simulator

.claude/                 Claude Code configuration
  agents/                 Agent definitions (build, test, review)
  skills/                 Skill definitions (build-app, run-tests, add-test, deploy-sim)
```

## Quick start

```bash
# Build for Forerunner 970
./scripts/build.sh

# Run unit tests
./scripts/test.sh

# Build and launch in the simulator
./scripts/sim.sh
```

All scripts accept an optional device ID as the first argument and a key path as the second:

```bash
./scripts/build.sh fenix7 /path/to/developer_key.der
```

## Testing

The project uses a **separate test project** (in `tests/`) to avoid inflating the production app's memory footprint. Test code uses the `(:test)` annotation and `Toybox.Test` assertions, which are automatically stripped from release builds.

### Writing tests

Create test files in `tests/source/` following the `<ClassName>Test.mc` naming convention:

```monkey-c
using Toybox.Test;

(:test)
function testSomething(logger as Test.Logger) as Boolean {
    var model = new DataModel();
    model.setValue(42);
    Test.assertEqual(model.getValue(), 42);
    return true;
}
```

### Test design principles

- **Keep logic testable**: Business logic lives in `DataModel.mc` with no UI imports, making it directly testable without mocking the View lifecycle.
- **Pure functions**: Static utility methods (`metersToFeet`, `speedToPace`, `clamp`) are the easiest to test — no state setup required.
- **Edge cases**: Always test boundary conditions (zero, negative, max values). The included tests demonstrate this pattern.
- **Logger for diagnostics**: Use `logger.debug()` / `logger.info()` inside tests for diagnostic output without affecting pass/fail.

### Running tests

```bash
./scripts/test.sh           # Default: fr970
./scripts/test.sh fenix7    # Test against a different device
```

## Using with Claude Code

This project includes Claude Code agents and skills to accelerate development.

### Agents

| Agent | Description |
|-------|-------------|
| `build` | Compiles the app and diagnoses build failures |
| `test` | Runs the test suite and reports results |
| `review` | Reviews Monkey C code for memory, API, and platform issues |

### Skills (slash commands)

| Skill | Description |
|-------|-------------|
| `/build-app` | Build the app for a target device |
| `/run-tests` | Compile and run the full test suite |
| `/add-test` | Generate unit tests for a function or class |
| `/deploy-sim` | Build and launch in the simulator |

### Example workflows

**Add a new feature with tests:**
```
> Add a heart rate display to the main view. Write tests for the data processing.
```

**Review code before committing:**
```
> Review the DataModel for memory issues and API compatibility.
```

**Debug a build failure:**
```
> /build-app
```

## Architecture notes

### Memory management

Connect IQ devices have strict memory limits (28-124 KB depending on device). The architecture separates concerns to minimize memory use:

- **DataModel** holds state and logic with no UI dependencies
- **View** reads from the model on each `onUpdate` cycle — no cached UI state
- **Delegate** handles input and delegates to the model

### Supported devices

Configured in `manifest.xml`. The primary target is the Forerunner 970. Additional devices:

| Device | ID |
|--------|----|
| Forerunner 970 | `fr970` |
| Forerunner 965 | `fr965` |
| Forerunner 265 | `fr265` |
| Fenix 7 / 7S / 7X | `fenix7` / `fenix7s` / `fenix7x` |
| Venu 2 | `venu2` |
| Venu 3 | `venu3` |
| Epix Gen 2 | `epix2` |

To add a device, add a `<iq:product>` entry in `manifest.xml`.

## License

See [LICENSE](LICENSE).
