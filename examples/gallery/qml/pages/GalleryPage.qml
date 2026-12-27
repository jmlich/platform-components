import QtQuick 2.0
import "../components/platform"

PageListPL {
    id: page
    title: "Platform components"

    model: app.galleryPages

    delegate: ListItemPL {
        contentHeight: styler.themeItemSizeSmall
        onClicked: app.openPage(index)

        LabelPL {
            anchors.left: parent.left
            anchors.leftMargin: styler.themeHorizontalPageMargin
            anchors.right: parent.right
            anchors.rightMargin: styler.themeHorizontalPageMargin
            anchors.verticalCenter: parent.verticalCenter
            text: modelData.title
        }
    }
}
