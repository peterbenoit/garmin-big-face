import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Test;
import Toybox.WatchUi;

(:test)
function widestValuesFitTheRoundScreen(logger as Test.Logger) as Boolean {
    var bitmap = Graphics.createBufferedBitmap({ :width => 10, :height => 10 }).get() as BufferedBitmap;
    var dc = bitmap.getDc();
    var view = new BigFaceView();
    var upper = view.rowWidth(dc,
        [WatchUi.loadResource(Rez.Drawables.Temperature) as BitmapResource, "108°"],
        [WatchUi.loadResource(Rez.Drawables.Battery) as BitmapResource, "23h"]);
    var heart = [WatchUi.loadResource(Rez.Drawables.Heart) as BitmapResource, "188"] as Item;
    var steps = WatchUi.loadResource(Rez.Drawables.Steps) as BitmapResource;
    var lower = view.rowWidth(dc, heart, [steps, "28.8k"]);
    var lowerWithComma = view.rowWidth(dc, heart, [steps, "8,888"]);
    var upperRoom = Layout.widthAt(Layout.UPPER_Y, Layout.TEXT_SIZE);
    var lowerRoom = Layout.widthAt(Layout.LOWER_Y, Layout.TEXT_SIZE);
    logger.debug("upper " + upper + " of " + upperRoom + ", lower " + lower + " of " + lowerRoom);
    Test.assert(upper <= upperRoom);
    Test.assert(lower <= lowerRoom);
    Test.assert(lowerWithComma <= lowerRoom);
    return true;
}
