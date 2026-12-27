import QtQuick 2.0
import "../components/platform"

PageEmptyPL {
    id: page
    title: "Empty page"

    Rectangle {
        anchors.fill: parent
        anchors.margins: styler.themePaddingLarge
        border.color: styler.themeHighlightColor
        color: "transparent"

        LabelPL {
            anchors.centerIn: parent
            text: "PageEmptyPL: the content fills the page"
        }
    }
}
