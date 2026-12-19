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
        var isFahrenheit = System.getDeviceSettings().temperatureUnits == System.UNIT_STATUTE;
        return Format.temperature(conditions == null ? null : conditions.temperature, isFahrenheit);
    }

    (:live)
    function batteryLevel() as Float {
        return Format.progress(System.getSystemStats().battery, 100);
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
    function stepProgress() as Float {
        var info = ActivityMonitor.getInfo();
        return Format.progress(info.steps, info.stepGoal);
    }

    (:sample) function time() as String { return Format.time(0, 58, false); }
    (:sample) function date() as String { return "Wed 28"; }
    (:sample) function temperature() as String { return Format.temperature(40, true); }
    (:sample) function batteryLevel() as Float { return 0.65f; }
    (:sample) function heartRate() as String { return Format.heartRate(188); }
    (:sample) function stepProgress() as Float { return 0.8f; }
}
