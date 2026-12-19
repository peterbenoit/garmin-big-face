import Toybox.Activity;
import Toybox.ActivityMonitor;
import Toybox.Lang;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.Weather;

module Readings {

    (:live)
    function time() as String {
        var clock = System.getClockTime();
        return Format.time(clock.hour, clock.min, System.getDeviceSettings().is24Hour);
    }

    (:live)
    function date() as String {
        var today = Gregorian.info(Time.now(), Time.FORMAT_MEDIUM);
        return Lang.format("$1$ $2$", [today.day_of_week, today.day]);
    }

    (:live)
    function temperature() as String {
        var conditions = Weather.getCurrentConditions();
        return Format.fahrenheit(conditions == null ? null : conditions.temperature);
    }

    (:live)
    function battery() as String {
        return Format.batteryLeft(System.getSystemStats().batteryInDays);
    }

    (:live)
    function heartRate() as String {
        var activity = Activity.getActivityInfo();
        if (activity != null && activity.currentHeartRate != null) {
            return Format.heartRate(activity.currentHeartRate);
        }
        return Format.heartRate(lastRecordedHeartRate());
    }

    (:live)
    function lastRecordedHeartRate() as Number? {
        var sample = ActivityMonitor.getHeartRateHistory(1, true).next();
        if (sample == null || sample.heartRate == ActivityMonitor.INVALID_HR_SAMPLE) {
            return null;
        }
        return sample.heartRate;
    }

    (:live)
    function steps() as String {
        return Format.steps(ActivityMonitor.getInfo().steps);
    }

    (:sample) function time() as String { return Format.time(0, 58, false); }
    (:sample) function date() as String { return "Wed 28"; }
    (:sample) function temperature() as String { return Format.fahrenheit(40); }
    (:sample) function battery() as String { return Format.batteryLeft(12.5f); }
    (:sample) function heartRate() as String { return Format.heartRate(188); }
    (:sample) function steps() as String { return Format.steps(28888); }
}
