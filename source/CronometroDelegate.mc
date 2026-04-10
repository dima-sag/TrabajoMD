using Toybox.WatchUi;

class CronometroDelegate extends WatchUi.BehaviorDelegate {

    hidden var _view;

    function initialize(view) {
        BehaviorDelegate.initialize();
        _view = view;
    }

    // START / STOP button (usually the upper-right physical button)
    function onSelect() {
        if (_view.isRunning()) {
            _view.pause();
        } else {
            _view.start();
        }
        return true;
    }

    // DOWN button / swipe: record a lap while running, reset when stopped
    function onNextPage() {
        if (_view.isRunning()) {
            _view.lap();
        } else if (_view.hasElapsed()) {
            _view.reset();
        }
        return true;
    }

    // UP button / swipe: also usable to record laps
    function onPreviousPage() {
        if (_view.isRunning()) {
            _view.lap();
        }
        return true;
    }
}
