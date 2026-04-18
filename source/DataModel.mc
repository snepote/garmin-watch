using Toybox.Lang;
using Toybox.Math;
using Toybox.Time;
using Toybox.Time.Gregorian;

// Business logic layer — keep free of UI imports so it stays testable.
class DataModel {

    private var _value as Number;
    private var _title as String;

    function initialize() {
        _value = 0;
        _title = "Garmin Watch";
    }

    function getValue() as Number {
        return _value;
    }

    function setValue(v as Number) as Void {
        _value = v;
    }

    function getTitle() as String {
        return _title;
    }

    function setTitle(t as String) as Void {
        _title = t;
    }

    function getFormattedValue() as String {
        return _value.format("%d");
    }

    function increment() as Void {
        _value += 1;
    }

    function reset() as Void {
        _value = 0;
    }

    // Convert meters to feet.
    static function metersToFeet(meters as Float) as Float {
        return meters * 3.28084f;
    }

    // Convert m/s to pace (min/km) as formatted string.
    static function speedToPace(mps as Float) as String {
        if (mps <= 0.0f) {
            return "--:--";
        }
        var secPerKm = 1000.0f / mps;
        var mins = (secPerKm / 60.0f).toNumber();
        var secs = (secPerKm % 60.0f).toNumber();
        return mins.format("%d") + ":" + secs.format("%02d");
    }

    // Clamp a number to a range.
    static function clamp(value as Number, low as Number, high as Number) as Number {
        if (value < low) {
            return low;
        }
        if (value > high) {
            return high;
        }
        return value;
    }
}
