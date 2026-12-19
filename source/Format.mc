import Toybox.Lang;
import Toybox.Math;

module Format {

    const MISSING = "--";

    function time(hour as Number, minute as Number, is24Hour as Boolean) as String {
        var minutes = minute.format("%02d");
        if (is24Hour) {
            return hour.format("%02d") + ":" + minutes;
        }
        var hour12 = hour % 12;
        return (hour12 == 0 ? 12 : hour12).toString() + ":" + minutes;
    }

    function temperature(celsius as Numeric?, isFahrenheit as Boolean) as String {
        if (celsius == null) {
            return MISSING;
        }
        var degrees = isFahrenheit ? celsius * 1.8 + 32 : celsius;
        return Math.round(degrees).toNumber().toString() + "°";
    }

    function heartRate(bpm as Number?) as String {
        return bpm == null ? MISSING : bpm.toString();
    }

    // Share of a goal reached, from 0 to 1. No reading or no goal counts as 0.
    function progress(value as Numeric?, goal as Numeric?) as Float {
        if (value == null || goal == null || goal <= 0 || value <= 0) {
            return 0.0f;
        }
        return value >= goal ? 1.0f : value.toFloat() / goal.toFloat();
    }
}
