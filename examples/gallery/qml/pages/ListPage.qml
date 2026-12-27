import QtQuick 2.0
import "../components/platform"

PageListPL {
    id: page
    title: "List"
    placeholderEnabled: rows.count === 0
    placeholderText: "The list is empty"

    pageMenu: PageMenuPL {
        PageMenuItemPL {
            iconSource: styler.iconRefresh
            text: "Add a row"
            onClicked: rows.append({ "name": "Row " + (rows.count + 1) })
        }
    }

    model: ListModel {
        id: rows
        ListElement { name: "Row 1" }
        ListElement { name: "Row 2" }
        ListElement { name: "Row 3" }
    }

    delegate: ListItemPL {
        id: listItem
        contentHeight: styler.themeItemSizeSmall

        menu: ContextMenuPL {
            ContextMenuItemPL {
                iconName: styler.iconDelete
                text: "Remove"
                onClicked: rows.remove(model.index)
            }
        }

        LabelPL {
            anchors.left: parent.left
            anchors.leftMargin: styler.themeHorizontalPageMargin
            anchors.verticalCenter: parent.verticalCenter
            text: model.name
        }
    }
}
