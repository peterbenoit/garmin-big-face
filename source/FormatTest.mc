import Toybox.Lang;
import Toybox.Test;

(:test)
function timeHandlesMidnightNoonAnd24Hour(logger as Test.Logger) as Boolean {
    Test.assertEqual("12:05", Format.time(0, 5, false));
    Test.assertEqual("12:00", Format.time(12, 0, false));
    Test.assertEqual("11:59", Format.time(23, 59, false));
    Test.assertEqual("00:05", Format.time(0, 5, true));
    return true;
}

(:test)
function temperatureConvertsAndRounds(logger as Test.Logger) as Boolean {
    Test.assertEqual("32°", Format.fahrenheit(0));
    Test.assertEqual("72°", Format.fahrenheit(22));
    Test.assertEqual("-4°", Format.fahrenheit(-20));
    Test.assertEqual("--", Format.fahrenheit(null));
    return true;
}

(:test)
function batteryShowsDaysThenHours(logger as Test.Logger) as Boolean {
    Test.assertEqual("9d", Format.batteryLeft(9.9f));
    Test.assertEqual("1d", Format.batteryLeft(1.0f));
    Test.assertEqual("12h", Format.batteryLeft(0.5f));
    return true;
}

(:test)
function stepsStayShort(logger as Test.Logger) as Boolean {
    Test.assertEqual("0", Format.steps(0));
    Test.assertEqual("999", Format.steps(999));
    Test.assertEqual("8,032", Format.steps(8032));
    Test.assertEqual("12.3k", Format.steps(12399));
    Test.assertEqual("--", Format.steps(null));
    return true;
}

(:test)
function heartRateHandlesNoReading(logger as Test.Logger) as Boolean {
    Test.assertEqual("64", Format.heartRate(64));
    Test.assertEqual("--", Format.heartRate(null));
    return true;
}
