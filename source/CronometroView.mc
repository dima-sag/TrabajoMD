using Toybox.WatchUi;
using Toybox.Graphics;
using Toybox.System;
using Toybox.Lang;
using Toybox.Timer;

class CronometroView extends WatchUi.View {

    hidden var _elapsedMs;
    hidden var _lastStartMs;
    hidden var _running;
    hidden var _timer;
    hidden var _laps;

    function initialize() {
        View.initialize();
        _elapsedMs = 0;
        _lastStartMs = 0;
        _running = false;
        _timer = new Timer.Timer();
        _laps = [];
    }

    function onLayout(dc) {
    }

    function onShow() {
        if (_running) {
            _timer.start(method(:onTick), 100, true);
        }
    }

    function onHide() {
        _timer.stop();
    }

    function start() {
        if (!_running) {
            _running = true;
            _lastStartMs = System.getTimer();
            _timer.start(method(:onTick), 100, true);
            WatchUi.requestUpdate();
        }
    }

    function pause() {
        if (_running) {
            var now = System.getTimer();
            _elapsedMs += now - _lastStartMs;
            _running = false;
            _timer.stop();
            WatchUi.requestUpdate();
        }
    }

    function reset() {
        _running = false;
        _elapsedMs = 0;
        _lastStartMs = 0;
        _laps = [];
        _timer.stop();
        WatchUi.requestUpdate();
    }

    function lap() {
        if (_running || _elapsedMs > 0) {
            _laps.add(currentElapsedMs());
            WatchUi.requestUpdate();
        }
    }

    function isRunning() {
        return _running;
    }

    function hasElapsed() {
        return _elapsedMs > 0 || _running;
    }

    function onTick() {
        WatchUi.requestUpdate();
    }

    function currentElapsedMs() {
        if (_running) {
            return _elapsedMs + (System.getTimer() - _lastStartMs);
        }
        return _elapsedMs;
    }

    function formatTime(ms) {
        var totalSeconds = ms / 1000;
        var hours = totalSeconds / 3600;
        var minutes = (totalSeconds / 60) % 60;
        var seconds = totalSeconds % 60;
        var hundredths = (ms % 1000) / 10;

        if (hours > 0) {
            return Lang.format("$1$:$2$:$3$", [
                hours.format("%d"),
                minutes.format("%02d"),
                seconds.format("%02d")
            ]);
        }
        return Lang.format("$1$:$2$.$3$", [
            minutes.format("%02d"),
            seconds.format("%02d"),
            hundredths.format("%02d")
        ]);
    }

    function onUpdate(dc) {
        var width = dc.getWidth();
        var height = dc.getHeight();
        var centerX = width / 2;
        var centerY = height / 2;

        // Background
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        // Title
        dc.setColor(Graphics.COLOR_YELLOW, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, centerY - 70, Graphics.FONT_TINY,
            "CRONOMETRO", Graphics.TEXT_JUSTIFY_CENTER);

        // Main time
        var elapsed = currentElapsedMs();
        var timeString = formatTime(elapsed);
        var timeColor = _running ? Graphics.COLOR_GREEN : Graphics.COLOR_WHITE;
        dc.setColor(timeColor, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, centerY - 40, Graphics.FONT_NUMBER_MEDIUM,
            timeString, Graphics.TEXT_JUSTIFY_CENTER);

        // Last lap
        if (_laps.size() > 0) {
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            var lastLap = _laps[_laps.size() - 1];
            var lapLabel = Lang.format("Vuelta $1$: $2$", [
                _laps.size(),
                formatTime(lastLap)
            ]);
            dc.drawText(centerX, centerY + 10, Graphics.FONT_XTINY,
                lapLabel, Graphics.TEXT_JUSTIFY_CENTER);
        }

        // Hints
        dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
        var mainHint = _running ? "START: Pausar" : "START: Iniciar";
        dc.drawText(centerX, centerY + 35, Graphics.FONT_XTINY,
            mainHint, Graphics.TEXT_JUSTIFY_CENTER);

        var secondHint;
        if (_running) {
            secondHint = "DOWN: Vuelta";
        } else if (_elapsedMs > 0) {
            secondHint = "DOWN: Reiniciar";
        } else {
            secondHint = "BACK: Salir";
        }
        dc.drawText(centerX, centerY + 50, Graphics.FONT_XTINY,
            secondHint, Graphics.TEXT_JUSTIFY_CENTER);
    }
}
