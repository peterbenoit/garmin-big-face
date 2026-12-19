import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

typedef Item as [BitmapResource, String];

class HalfRingsView extends WatchUi.WatchFace {

    private const CENTERED = Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER;
    private const LEFT = Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER;

    private var _textFont as VectorFont;
    private var _timeFont as VectorFont;
    private var _sleepTimeFont as VectorFont;
    private var _temperature as BitmapResource;
    private var _battery as BitmapResource;
    private var _heart as BitmapResource;
    private var _steps as BitmapResource;
    private var _isAsleep as Boolean = false;

    function initialize() {
        WatchFace.initialize();
        _textFont = Layout.font(Layout.TEXT_SIZE);
        _timeFont = Layout.font(Layout.TIME_SIZE);
        _sleepTimeFont = Layout.font(Layout.SLEEP_TIME_SIZE);
        _temperature = loadIcon(Rez.Drawables.Temperature);
        _battery = loadIcon(Rez.Drawables.Battery);
        _heart = loadIcon(Rez.Drawables.Heart);
        _steps = loadIcon(Rez.Drawables.Steps);
    }

    private function loadIcon(id as ResourceId) as BitmapResource {
        return WatchUi.loadResource(id) as BitmapResource;
    }

    function onEnterSleep() as Void {
        _isAsleep = true;
        WatchUi.requestUpdate();
    }

    function onExitSleep() as Void {
        _isAsleep = false;
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();
        dc.setAntiAlias(true);

        if (_isAsleep) {
            // Burn-in protection: dim, few lit pixels, and moves each minute.
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            drawTimeAndDate(dc, _sleepTimeFont, Layout.SLEEP_SHIFT + (System.getClockTime().min % 5 - 2) * 8);
            return;
        }

        Rings.drawBattery(dc, Readings.batteryLevel());
        Rings.drawSteps(dc, Readings.stepProgress());
        drawLegend(dc);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        drawTimeAndDate(dc, _timeFont, 0);
        drawRow(dc, Layout.ROW_Y, [_heart, Readings.heartRate()], [_temperature, Readings.temperature()]);
    }

    private function drawTimeAndDate(dc as Dc, timeFont as VectorFont, shift as Number) as Void {
        var x = dc.getWidth() / 2;
        dc.drawText(x, Layout.DATE_Y + shift, _textFont, Readings.date(), CENTERED);
        dc.drawText(x, Layout.TIME_Y + shift, timeFont, Readings.time(), CENTERED);
    }

    // Each icon sits beside the start of the ring it names.
    private function drawLegend(dc as Dc) as Void {
        var center = dc.getWidth() / 2;
        var offset = Layout.COLUMN_GAP / 2;
        dc.drawBitmap(center - offset - _battery.getWidth(), Layout.LEGEND_Y - _battery.getHeight() / 2, _battery);
        dc.drawBitmap(center + offset, Layout.LEGEND_Y - _steps.getHeight() / 2, _steps);
    }

    private function drawRow(dc as Dc, y as Number, left as Item, right as Item) as Void {
        var width = rowWidth(dc, left, right);
        var x = (dc.getWidth() - width) / 2;
        drawItem(dc, x, y, left);
        drawItem(dc, x + itemWidth(dc, left) + Layout.COLUMN_GAP, y, right);
    }

    private function drawItem(dc as Dc, x as Number, y as Number, item as Item) as Void {
        var icon = item[0];
        dc.drawBitmap(x, y - icon.getHeight() / 2, icon);
        dc.drawText(x + icon.getWidth() + Layout.ICON_GAP, y, _textFont, item[1], LEFT);
    }

    private function itemWidth(dc as Dc, item as Item) as Number {
        return item[0].getWidth() + Layout.ICON_GAP + dc.getTextWidthInPixels(item[1], _textFont);
    }

    function rowWidth(dc as Dc, left as Item, right as Item) as Number {
        return itemWidth(dc, left) + Layout.COLUMN_GAP + itemWidth(dc, right);
    }
}
