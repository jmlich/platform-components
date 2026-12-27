import QtQuick 2.0
import "platform"

// What an app gives the components: app, styler and truncModes
Item {
    id: harness
    height: 600
    width: 800

    property var styler: StylerPL {}
    property var truncModes: TruncationModes {}
    property var app: ApplicationWindowPL {
        property bool infoActive: false

        function tr(message) {
            return message;
        }

        function createObject(page, options, parent) {
            var pc = Qt.createComponent(page);
            if (pc.status === Component.Error) {
                console.log("Error while creating component", pc.errorString());
                return null;
            }
            return pc.createObject(parent ? parent : app, options ? options : {});
        }
    }

    // the item under test goes here
    property alias holder: column

    Column {
        id: column
        width: parent.width
    }
}
