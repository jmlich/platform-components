import QtQuick 2.0
import QtTest 1.0
import "platform"

// The properties the apps use behave the same on every flavor
Harness {
    id: harness

    Component {
        id: comboBoxComponent
        ComboBoxPL {
            label: "Combo"
            model: ["first", "second", "third"]
        }
    }

    Component {
        id: textFieldComponent
        TextFieldPL {
            label: "Field"
        }
    }

    Component {
        id: textSwitchComponent
        TextSwitchPL {
            text: "Switch"
        }
    }

    Component {
        id: sliderComponent
        SliderPL {
            label: "Slider"
            maximumValue: 10
            minimumValue: 0
            stepSize: 1
        }
    }

    Component {
        id: listItemComponent
        ListItemPL {
            contentHeight: 40
        }
    }

    TestCase {
        name: "Controls"
        when: windowShown

        function init() {
            if (typeof failOnWarning === "function")
                failOnWarning(/.?/);
        }

        function test_comboBox() {
            var combo = createTemporaryObject(comboBoxComponent, holder);
            verify(combo);
            compare(combo.currentIndex, 0);
            compare(combo.value, "first");
            combo.currentIndex = 2;
            compare(combo.value, "third");
        }

        function test_textField() {
            var field = createTemporaryObject(textFieldComponent, holder);
            verify(field);
            var spy = createTemporaryObject(spyComponent, field, { "target": field, "signalName": "enter" });
            field.text = "hello";
            compare(field.text, "hello");
            // a tap in the middle of the component goes to its text input
            mouseClick(field);
            keyClick(Qt.Key_Return);
            compare(spy.count, 1);
        }

        function test_textSwitch() {
            var sw = createTemporaryObject(textSwitchComponent, holder);
            verify(sw);
            compare(sw.checked, false);
            sw.checked = true;
            compare(sw.checked, true);
        }

        function test_slider() {
            var slider = createTemporaryObject(sliderComponent, holder);
            verify(slider);
            slider.value = 7;
            compare(slider.value, 7);
            slider.value = 20;
            compare(slider.value, 10);
        }

        function test_listItem() {
            var item = createTemporaryObject(listItemComponent, holder);
            verify(item);
            var spy = createTemporaryObject(spyComponent, item, { "target": item, "signalName": "clicked" });
            verify(item.height >= 40);
            mouseClick(item);
            compare(spy.count, 1);
        }

        function test_styler() {
            var names = ["iconAbout", "iconBack", "iconBackward", "iconClear", "iconClose", "iconDelete",
                         "iconDown", "iconEdit", "iconEditClear", "iconFavorite", "iconForward", "iconMenu",
                         "iconPause", "iconPhone", "iconPreferences", "iconRefresh", "iconSave", "iconSearch",
                         "iconShare", "iconStart", "iconStop", "iconUp", "iconWebLink"];
            for (var i = 0; i < names.length; i++)
                verify(styler[names[i]], names[i] + " is empty");
            verify(styler.themeFontSizeMedium > 0);
            verify(styler.themePaddingLarge > 0);
            verify(styler.themeItemSizeSmall > 0);
        }

        function test_clipboard() {
            var clipboard = createTemporaryObject(clipboardComponent, holder);
            verify(clipboard);
            clipboard.copy("copied text");
            var edit = createTemporaryObject(textEditComponent, holder);
            edit.paste();
            compare(edit.text, "copied text");
        }

        function test_truncModes() {
            verify(truncModes.none !== truncModes.elide);
            verify(truncModes.elide !== truncModes.fade);
        }
    }

    Component {
        id: clipboardComponent
        ClipboardPL {}
    }

    Component {
        id: textEditComponent
        TextEdit {}
    }

    Component {
        id: spyComponent
        SignalSpy {}
    }
}
