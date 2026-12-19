import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;

// Every size and position, in pixels on the Venu 4 45mm (454 x 454).
module Layout {

    const SCREEN = 454;
    const FACE = "RobotoCondensedBold";

    const TEXT_SIZE = 72;
    const TIME_SIZE = 122;

    const DATE_Y = 86;
    const UPPER_Y = 162;
    const TIME_Y = 251;
    const LOWER_Y = 340;

    const ICON_GAP = 8;
    const COLUMN_GAP = 24;

    function font(size as Number) as VectorFont {
        return Graphics.getVectorFont({ :face => FACE, :size => size }) as VectorFont;
    }

    // Width of the round screen at the outer edge of a row of digits centered on y.
    function widthAt(y as Number, fontSize as Number) as Float {
        var radius = SCREEN / 2;
        var digitHeight = fontSize * 0.71;
        var distance = (y - radius).abs() + digitHeight / 2;
        return 2 * Math.sqrt(radius * radius - distance * distance).toFloat();
    }
}
