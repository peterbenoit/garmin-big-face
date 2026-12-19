import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class HalfRingsApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [ new HalfRingsView() ];
    }
}
