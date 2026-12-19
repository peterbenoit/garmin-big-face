import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;

// Two half rings that both fill from the bottom of the screen to the top.
module Rings {

    const BATTERY_COLOR = 0x55FF55;
    const BATTERY_TRACK = 0x153815;
    const STEPS_COLOR = 0x55FFFF;
    const STEPS_TRACK = 0x123A3A;

    const BOTTOM = 270;

    function drawBattery(dc as Dc, fraction as Float) as Void {
        drawRing(dc, -1, 1.0, BATTERY_TRACK);
        drawRing(dc, -1, fraction, BATTERY_COLOR);
    }

    function drawSteps(dc as Dc, fraction as Float) as Void {
        drawRing(dc, 1, 1.0, STEPS_TRACK);
        drawRing(dc, 1, fraction, STEPS_COLOR);
    }

    // side is -1 for the left half and 1 for the right half.
    function drawRing(dc as Dc, side as Number, fraction as Float, color as Number) as Void {
        if (fraction <= 0) {
            return;
        }
        var start = BOTTOM + side * Layout.RING_GAP;
        var sweep = sweepFor(fraction);
        var end = start + side * sweep;

        dc.setColor(color, Graphics.COLOR_TRANSPARENT);
        drawCap(dc, start);
        // drawArc draws a full circle when both angles match.
        if (sweep > 0) {
            dc.setPenWidth(Layout.RING_WIDTH);
            dc.drawArc(Layout.SCREEN / 2, Layout.SCREEN / 2, Layout.RING_RADIUS,
                side > 0 ? Graphics.ARC_COUNTER_CLOCKWISE : Graphics.ARC_CLOCKWISE, start, end);
            drawCap(dc, end);
        }
    }

    function sweepFor(fraction as Float) as Number {
        return Math.round(Layout.RING_SWEEP * fraction).toNumber();
    }

    function drawCap(dc as Dc, degrees as Number) as Void {
        var angle = Math.toRadians(degrees);
        var center = Layout.SCREEN / 2;
        dc.fillCircle(center + Layout.RING_RADIUS * Math.cos(angle),
            center - Layout.RING_RADIUS * Math.sin(angle), Layout.RING_WIDTH / 2 - 1);
    }
}
