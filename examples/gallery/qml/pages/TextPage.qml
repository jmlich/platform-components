import QtQuick 2.0
import "../components/platform"

PagePL {
    id: page
    title: "Text"

    Column {
        spacing: styler.themePaddingMedium
        width: parent.width

        SectionHeaderPL {
            text: "Labels"
        }

        LabelPL {
            anchors.left: parent.left
            anchors.leftMargin: styler.themeHorizontalPageMargin
            anchors.right: parent.right
            anchors.rightMargin: styler.themeHorizontalPageMargin
            text: "LabelPL wraps a long text. The quick brown fox jumps over the lazy dog, again and again."
            wrapMode: Text.WordWrap
        }

        LabelPL {
            anchors.left: parent.left
            anchors.leftMargin: styler.themeHorizontalPageMargin
            anchors.right: parent.right
            anchors.rightMargin: styler.themeHorizontalPageMargin
            color: styler.themeSecondaryColor
            font.pixelSize: styler.themeFontSizeSmall
            text: "LabelPL with truncModes.elide cuts a text that is too long for one line of the page"
            truncMode: truncModes.elide
        }

        DetailItemPL {
            label: "Detail item"
            value: "value"
            width: parent.width
        }

        SectionHeaderPL {
            text: "Input"
        }

        FormLayoutPL {
            TextFieldPL {
                label: "Text field"
                placeholderText: "Write here"
            }
        }

        SearchFieldPL {
            placeholderText: "Search"
            width: parent.width
        }

        TextAreaPL {
            text: "TextAreaPL\nhas more lines."
        }
    }
}
