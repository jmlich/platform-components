import QtQuick 2.0
import QtTest 1.0
import "components.js" as Components

// Every component of the flavor loads and creates without a warning
Harness {
    TestCase {
        name: "Create"
        when: windowShown

        function init() {
            // Qt 6.3 and later
            if (typeof failOnWarning === "function")
                failOnWarning(/.?/);
        }

        function test_create_data() {
            var rows = [];
            for (var i = 0; i < Components.names.length; i++)
                rows.push({ "tag": Components.names[i] });
            return rows;
        }

        function test_create(data) {
            var component = Qt.createComponent(Qt.resolvedUrl("platform/" + data.tag + ".qml"));
            tryVerify(function () { return component.status !== Component.Loading; });
            compare(component.status, Component.Ready, component.errorString());
            // a drawer belongs to the window, as ApplicationWindowPL.initPages() creates it
            var parent = data.tag === "MenuDrawerPL" ? app : holder;
            var object = component.createObject(parent);
            verify(object !== null, "createObject() returned null");
            wait(0);
            object.destroy();
        }
    }
}
