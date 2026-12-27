import QtQuick 2.0
import "components/platform"
import "components/app" as App

ApplicationWindowPL {
    id: app
    title: "Platform components"
    initialPage: Qt.resolvedUrl("pages/GalleryPage.qml")

    // What the components expect from the app
    property bool infoActive: false
    property var  styler: App.Styler {}
    property var  truncModes: TruncationModes {}

    // The pages of the gallery; the tests open each of them
    readonly property var galleryPages: [
        { "title": "Controls", "file": "pages/ControlsPage.qml" },
        { "title": "Text", "file": "pages/TextPage.qml" },
        { "title": "List", "file": "pages/ListPage.qml" },
        { "title": "Expanding sections", "file": "pages/SectionsPage.qml" },
        { "title": "Dialogs and popups", "file": "pages/DialogsPage.qml" },
        { "title": "Icons", "file": "pages/IconsPage.qml" },
        { "title": "Empty page", "file": "pages/EmptyPage.qml" }
    ]

    function openPage(index) {
        return app.pages.push(Qt.resolvedUrl(galleryPages[index].file));
    }

    function closePage() {
        app.pages.pop();
    }

    function tr(message) {
        return qsTr(message);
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
