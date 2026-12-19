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

    function fahrenheit(celsius as Numeric?) as String {
        if (celsius == null) {
            return MISSING;
        }
        return Math.round(celsius * 1.8 + 32).toNumber().toString() + "°";
    }

    // Rounds down so the watch never promises more charge than it has.
    function batteryLeft(days as Float) as String {
        if (days < 1) {
            return (days * 24).toNumber().toString() + "h";
        }
        return days.toNumber().toString() + "d";
    }

    function heartRate(bpm as Number?) as String {
        return bpm == null ? MISSING : bpm.toString();
    }

    // Five-digit counts are shortened so the text never has to shrink.
    function steps(count as Number?) as String {
        if (count == null) {
            return MISSING;
        }
        if (count < 1000) {
            return count.toString();
        }
        if (count < 10000) {
            return (count / 1000).toString() + "," + (count % 1000).format("%03d");
        }
        return (count / 1000).toString() + "." + (count % 1000 / 100).toString() + "k";
    }
}
