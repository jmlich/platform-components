import QtQuick 2.0
import "../components/platform"

PagePL {
    id: page
    title: "Icons"

    // every icon property of the styler, so a missing icon shows on each platform
    property var iconNames: {
        var names = [];
        for (var key in styler) {
            if (key.indexOf("icon") === 0 && typeof styler[key] === "string")
                names.push(key);
        }
        names.sort();
        return names;
    }

    Flow {
        anchors.left: parent.left
        anchors.leftMargin: styler.themeHorizontalPageMargin
        anchors.right: parent.right
        anchors.rightMargin: styler.themeHorizontalPageMargin
        spacing: styler.themePaddingMedium

        Repeater {
            model: page.iconNames

            Column {
                width: styler.themeItemSizeLarge * 1.5

                IconPL {
                    anchors.horizontalCenter: parent.horizontalCenter
                    iconHeight: styler.themeIconSizeMedium
                    iconName: styler[modelData]
                }

                LabelPL {
                    font.pixelSize: styler.themeFontSizeExtraSmall
                    horizontalAlignment: Text.AlignHCenter
                    text: modelData
                    width: parent.width
                    wrapMode: Text.WrapAnywhere
                }
            }
        }
    }
}
