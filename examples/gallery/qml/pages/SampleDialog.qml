import QtQuick 2.0
import "../components/platform"

DialogPL {
    id: dialog
    title: "Dialog"

    property alias name: field.text

    Column {
        width: parent.width

        FormLayoutPL {
            TextFieldPL {
                id: field
                label: "Name"
            }
        }
    }
}
