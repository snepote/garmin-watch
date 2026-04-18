using Toybox.WatchUi as Ui;
using Toybox.System as Sys;

class GarminWatchDelegate extends Ui.BehaviorDelegate {

    function initialize() {
        BehaviorDelegate.initialize();
    }

    function onSelect() as Boolean {
        return true;
    }

    function onBack() as Boolean {
        Ui.popView(Ui.SLIDE_RIGHT);
        return true;
    }

    function onMenu() as Boolean {
        Ui.pushView(
            new Rez.Menus.MainMenu(),
            new GarminWatchMenuDelegate(),
            Ui.SLIDE_UP
        );
        return true;
    }
}

class GarminWatchMenuDelegate extends Ui.MenuInputDelegate {

    function initialize() {
        MenuInputDelegate.initialize();
    }

    function onMenuItem(item as Symbol) as Void {
        if (item == :item_1) {
            // Handle menu item 1
        } else if (item == :item_2) {
            // Handle menu item 2
        }
    }
}
