import QtQuick 2.0
import "../components/platform"

PagePL {
    id: page
    title: "Controls"

    Column {
        spacing: styler.themePaddingMedium
        width: parent.width

        FormLayoutPL {
            TextSwitchPL {
                id: textSwitch
                checked: true
                description: "TextSwitchPL with a description"
                text: "Switch"
            }

            SliderPL {
                id: slider
                label: "Slider"
                maximumValue: 10
                minimumValue: 0
                stepSize: 1
                value: 3
                valueText: value
            }

            ComboBoxPL {
                id: comboBox
                label: "Combo box"
                model: ["First", "Second", "Third"]
            }

            ValueButtonPL {
                label: "Value button"
                value: comboBox.value
            }
        }

        ButtonPL {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "Button"
        }

        IconButtonPL {
            anchors.horizontalCenter: parent.horizontalCenter
            iconHeight: styler.themeIconSizeMedium
            iconName: styler.iconRefresh
        }

        BusyIndicatorSmallPL {
            anchors.horizontalCenter: parent.horizontalCenter
            running: true
        }

        ProgressBarPL {
            label: "Progress bar"
            maximumValue: 10
            minimumValue: 0
            value: slider.value
            valueText: slider.value + " / 10"
            width: parent.width
        }
    }
}
