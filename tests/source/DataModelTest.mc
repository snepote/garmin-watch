using Toybox.Test;
using Toybox.Lang;

// -----------------------------------------------------------------
// DataModel unit tests
//
// Each function annotated with (:test) receives a Logger and must
// return true to pass. Use Test.assertEqual / Test.assertEqualMessage
// for assertions. The :test annotation ensures these functions are
// stripped from production builds automatically.
// -----------------------------------------------------------------

(:test)
function testInitialValueIsZero(logger as Test.Logger) as Boolean {
    var model = new DataModel();
    Test.assertEqual(model.getValue(), 0);
    logger.debug("Initial value correctly set to 0");
    return true;
}

(:test)
function testSetAndGetValue(logger as Test.Logger) as Boolean {
    var model = new DataModel();
    model.setValue(42);
    Test.assertEqual(model.getValue(), 42);
    return true;
}

(:test)
function testIncrement(logger as Test.Logger) as Boolean {
    var model = new DataModel();
    model.increment();
    model.increment();
    model.increment();
    Test.assertEqual(model.getValue(), 3);
    return true;
}

(:test)
function testReset(logger as Test.Logger) as Boolean {
    var model = new DataModel();
    model.setValue(99);
    model.reset();
    Test.assertEqual(model.getValue(), 0);
    return true;
}

(:test)
function testGetFormattedValue(logger as Test.Logger) as Boolean {
    var model = new DataModel();
    model.setValue(7);
    Test.assertEqual(model.getFormattedValue(), "7");
    return true;
}

(:test)
function testDefaultTitle(logger as Test.Logger) as Boolean {
    var model = new DataModel();
    Test.assertEqual(model.getTitle(), "Garmin Watch");
    return true;
}

(:test)
function testSetTitle(logger as Test.Logger) as Boolean {
    var model = new DataModel();
    model.setTitle("My Run");
    Test.assertEqual(model.getTitle(), "My Run");
    return true;
}

// --- Static utility tests ---

(:test)
function testMetersToFeet(logger as Test.Logger) as Boolean {
    var feet = DataModel.metersToFeet(1.0f);
    // 1 meter ~ 3.28084 feet
    var diff = (feet - 3.28084f);
    if (diff < 0) { diff = -diff; }
    Test.assert(diff < 0.001f);
    logger.debug("1m = " + feet.format("%.2f") + " ft");
    return true;
}

(:test)
function testSpeedToPaceNormal(logger as Test.Logger) as Boolean {
    // 3.0 m/s => 1000/3.0 = 333.33 sec/km => 5:33
    var pace = DataModel.speedToPace(3.0f);
    Test.assertEqual(pace, "5:33");
    return true;
}

(:test)
function testSpeedToPaceZero(logger as Test.Logger) as Boolean {
    var pace = DataModel.speedToPace(0.0f);
    Test.assertEqual(pace, "--:--");
    return true;
}

(:test)
function testSpeedToPaceNegative(logger as Test.Logger) as Boolean {
    var pace = DataModel.speedToPace(-1.0f);
    Test.assertEqual(pace, "--:--");
    return true;
}

(:test)
function testClampWithinRange(logger as Test.Logger) as Boolean {
    Test.assertEqual(DataModel.clamp(5, 0, 10), 5);
    return true;
}

(:test)
function testClampBelowRange(logger as Test.Logger) as Boolean {
    Test.assertEqual(DataModel.clamp(-3, 0, 10), 0);
    return true;
}

(:test)
function testClampAboveRange(logger as Test.Logger) as Boolean {
    Test.assertEqual(DataModel.clamp(15, 0, 10), 10);
    return true;
}

(:test)
function testClampAtBoundaries(logger as Test.Logger) as Boolean {
    Test.assertEqual(DataModel.clamp(0, 0, 10), 0);
    Test.assertEqual(DataModel.clamp(10, 0, 10), 10);
    return true;
}
