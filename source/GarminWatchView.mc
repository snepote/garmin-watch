using Toybox.WatchUi as Ui;
using Toybox.Graphics as Gfx;
using Toybox.System as Sys;
using Toybox.Lang;

class GarminWatchView extends Ui.View {

    private var _model as DataModel;

    function initialize() {
        View.initialize();
        _model = new DataModel();
    }

    function onLayout(dc as Gfx.Dc) as Void {
        setLayout(Rez.Layouts.MainLayout(dc));
    }

    function onShow() as Void {
    }

    function onUpdate(dc as Gfx.Dc) as Void {
        var titleLabel = findDrawableById("TitleLabel") as Ui.Text;
        if (titleLabel != null) {
            titleLabel.setText(_model.getTitle());
        }

        var valueLabel = findDrawableById("ValueLabel") as Ui.Text;
        if (valueLabel != null) {
            valueLabel.setText(_model.getFormattedValue());
        }

        View.onUpdate(dc);
    }

    function onHide() as Void {
    }

    function getModel() as DataModel {
        return _model;
    }
}
