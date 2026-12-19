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
    Test.assertEqual("32°", Format.temperature(0, true));
    Test.assertEqual("72°", Format.temperature(22, true));
    Test.assertEqual("-4°", Format.temperature(-20, true));
    Test.assertEqual("22°", Format.temperature(22, false));
    Test.assertEqual("-20°", Format.temperature(-20, false));
    Test.assertEqual("--", Format.temperature(null, true));
    return true;
}

(:test)
function progressStaysBetweenZeroAndOne(logger as Test.Logger) as Boolean {
    Test.assertEqual(0.0f, Format.progress(0, 8000));
    Test.assertEqual(0.5f, Format.progress(4000, 8000));
    Test.assertEqual(1.0f, Format.progress(8000, 8000));
    Test.assertEqual(1.0f, Format.progress(20000, 8000));
    Test.assertEqual(0.0f, Format.progress(null, 8000));
    Test.assertEqual(0.0f, Format.progress(500, null));
    Test.assertEqual(0.0f, Format.progress(500, 0));
    return true;
}

(:test)
function heartRateHandlesNoReading(logger as Test.Logger) as Boolean {
    Test.assertEqual("64", Format.heartRate(64));
    Test.assertEqual("--", Format.heartRate(null));
    return true;
}
