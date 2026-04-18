using Toybox.Application as App;
using Toybox.WatchUi as Ui;
using Toybox.System as Sys;

class GarminWatchApp extends App.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function onStart(state as Dictionary?) as Void {
    }

    function onStop(state as Dictionary?) as Void {
    }

    function getInitialView() as [Ui.Views] or [Ui.Views, Ui.InputDelegates] {
        return [new GarminWatchView(), new GarminWatchDelegate()];
    }

    function onSettingsChanged() as Void {
        Ui.requestUpdate();
    }
}

function getApp() as GarminWatchApp {
    return App.getApp() as GarminWatchApp;
}
