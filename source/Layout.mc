import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;

// Every size and position, in pixels on the Venu 4 45mm (454 x 454).
module Layout {

    const SCREEN = 454;
    const FACE = "RobotoCondensedBold";

    const TEXT_SIZE = 72;
    const TIME_SIZE = 160;
    const SLEEP_TIME_SIZE = 122;

    const DATE_Y = 84;
    const TIME_Y = 186;
    const ROW_Y = 294;
    const LEGEND_Y = 376;
    // Moves the date and time down to the middle in always-on mode.
    const SLEEP_SHIFT = 83;

    const ICON_GAP = 8;
    const COLUMN_GAP = 24;

    const RING_WIDTH = 18;
    const RING_RADIUS = 214;
    const RING_CLEARANCE = 4;
    // Degrees between the vertical axis and the center of each ring's round end.
    const RING_GAP = 5;
    const RING_SWEEP = 180 - 2 * RING_GAP;

    function font(size as Number) as VectorFont {
        return Graphics.getVectorFont({ :face => FACE, :size => size }) as VectorFont;
    }

    // Width inside the rings at the outer edge of a band centered on y.
    function widthAt(y as Number, height as Numeric) as Float {
        var radius = RING_RADIUS - RING_WIDTH / 2 - RING_CLEARANCE;
        var distance = (y - SCREEN / 2).abs() + height / 2.0;
        return 2 * Math.sqrt(radius * radius - distance * distance).toFloat();
    }

    function digitHeight(fontSize as Number) as Float {
        return fontSize * 0.71;
    }
}
