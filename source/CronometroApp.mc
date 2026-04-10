using Toybox.Application;
using Toybox.WatchUi;

class CronometroApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function onStart(state) {
    }

    function onStop(state) {
    }

    function getInitialView() {
        var view = new CronometroView();
        var delegate = new CronometroDelegate(view);
        return [view, delegate];
    }
}
