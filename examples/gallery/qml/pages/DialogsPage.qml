import QtQuick 2.0
import "../components/platform"

PagePL {
    id: page
    title: "Dialogs and popups"

    property string result: "Nothing yet"

    Column {
        spacing: styler.themePaddingMedium
        width: parent.width

        LabelPL {
            anchors.horizontalCenter: parent.horizontalCenter
            text: page.result
        }

        ButtonPL {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "DialogPL"
            onClicked: {
                var dialog = app.pages.push(Qt.resolvedUrl("SampleDialog.qml"));
                dialog.accepted.connect(function () { page.result = "Name: " + dialog.name; });
            }
        }

        ButtonPL {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "DatePickerDialogPL"
            onClicked: {
                var dialog = app.pages.push(Qt.resolvedUrl("../components/platform/DatePickerDialogPL.qml"));
                dialog.accepted.connect(function () { page.result = "Date: " + dialog.date.toDateString(); });
            }
        }

        ButtonPL {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "TimePickerDialogPL"
            onClicked: {
                var dialog = app.pages.push(Qt.resolvedUrl("../components/platform/TimePickerDialogPL.qml"));
                dialog.accepted.connect(function () { page.result = "Time: " + dialog.hour + ":" + dialog.minute; });
            }
        }

        ButtonPL {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "RemorsePopupPL"
            onClicked: remorse.execute("Removing", function () { page.result = "Removed"; })
        }

        ButtonPL {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "PopupPL"
            onClicked: popup.showMessage("A message from PopupPL")
        }

        ButtonPL {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "ClipboardPL"
            onClicked: {
                clipboard.copy(page.result);
                page.result = "Copied";
            }
        }
    }

    RemorsePopupPL {
        id: remorse
    }

    PopupPL {
        id: popup
    }

    ClipboardPL {
        id: clipboard
    }
}
