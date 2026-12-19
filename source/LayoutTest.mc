import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Test;
import Toybox.WatchUi;

(:test)
function widestValuesFitInsideTheRings(logger as Test.Logger) as Boolean {
    var bitmap = Graphics.createBufferedBitmap({ :width => 10, :height => 10 }).get() as BufferedBitmap;
    var dc = bitmap.getDc();
    var textHeight = Layout.digitHeight(Layout.TEXT_SIZE);
    var textFont = Layout.font(Layout.TEXT_SIZE);

    var date = dc.getTextWidthInPixels("Wed 28", textFont);
    var dateRoom = Layout.widthAt(Layout.DATE_Y, textHeight);
    var time = dc.getTextWidthInPixels("20:08", Layout.font(Layout.TIME_SIZE));
    var timeRoom = Layout.widthAt(Layout.TIME_Y, Layout.digitHeight(Layout.TIME_SIZE));
    var row = new HalfRingsView().rowWidth(dc,
        [WatchUi.loadResource(Rez.Drawables.Heart) as BitmapResource, "188"],
        [WatchUi.loadResource(Rez.Drawables.Temperature) as BitmapResource, "108°"]);
    var rowRoom = Layout.widthAt(Layout.ROW_Y, textHeight);

    logger.debug("date " + date + " of " + dateRoom + ", time " + time + " of " + timeRoom
        + ", row " + row + " of " + rowRoom);
    Test.assert(date <= dateRoom);
    Test.assert(time <= timeRoom);
    Test.assert(row <= rowRoom);
    return true;
}

(:test)
function ringSweepMatchesProgress(logger as Test.Logger) as Boolean {
    Test.assertEqual(0, Rings.sweepFor(0.0f));
    Test.assertEqual(Layout.RING_SWEEP / 2, Rings.sweepFor(0.5f));
    Test.assertEqual(Layout.RING_SWEEP, Rings.sweepFor(1.0f));
    return true;
}
