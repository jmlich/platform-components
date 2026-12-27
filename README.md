# Platform components

QML components that let one app UI run on several platforms. The app writes its pages once with these components,
and each platform has its own implementation:

| Folder                | Platform                      | Qt           |
|-----------------------|-------------------------------|--------------|
| `src/platform.silica`     | Sailfish OS (Silica)      | 5.6, ES5 only |
| `src/platform.uuitk`      | Ubuntu Touch (Lomiri)     | 5.15         |
| `src/platform.kirigami`   | Linux desktop and Plasma Mobile (Kirigami) | 6 |
| `src/platform.qtcontrols` | Plain Qt Quick Controls, fallback | 5.15 and 6 |
| `src/platform.generic`    | Files shared by several flavors through symlinks | |

The components come from [Pure Maps](https://github.com/rinigus/pure-maps) by Rinigus. Amazfish, Confla and
Sailslack use them.

Every component ends in `PL`. Write the QML in the lowest common version: Qt 5.6 and ES5 (`var`, no arrow functions),
because the Silica flavor still runs there.

## Use in an app

The components are not installed as a QML module. Sailfish OS Harbour does not allow it, so every app bundles them.

1. Add this repository as a git submodule, for example as `platform-components`.
2. Map `src/platform.<flavor>/*.qml` to `qml/components/platform/` in the app resources. The `update-qrc.sh` of the
   app writes one `platform-<flavor>.qrc` for each flavor.
3. Put the app's own platform files in `qml/components/app.<flavor>/` and map them to `qml/components/app/`.

With CMake, `cmake/PlatformComponents.cmake` writes the `.qrc` file at configure time instead:

```cmake
include(platform-components/cmake/PlatformComponents.cmake)
platform_components_qrc(PLATFORM_QRC ${FLAVOR} "qml/components")
```

### What the app provides

- `app.<flavor>/Styler.qml`: extends `StylerPL` with the app's own icons and values. Create it as the global `styler`.
- `app.silica/CoverPage.qml`: the Sailfish OS cover. The Silica `ApplicationWindowPL` loads it from `../app`.
- Global `app`: the `ApplicationWindowPL` of the app, with its `id: app`, and on it:
  - `function tr(message)`: translates the button texts of the components;
  - `function createObject(page, options, parent)`: creates a page from a URL (Kirigami and Qt Quick Controls
    `StackPL`, `FileSelectorPL`);
  - `property bool infoActive`: Kirigami `StackPL` keeps the pages while it is true.
- Global `truncModes`: a `TruncationModes {}` from the library.

`examples/gallery/qml/main.qml` is a complete example.

`StylerPL` has the theme values (fonts, colors, sizes) and the icons the components use. An app that needs another
value adds it in its `Styler.qml`, or sets a different value there.

On Ubuntu Touch, `PopupPL` needs `Nemo.DBus` (nemo-qml-plugin-dbus), which the app ships. It sends notifications
with `Qt.application.name`. Its icon is
`share/icons/hicolor/172x172/apps/<styler.appIconName>.png`; set `appIconName` when the file has another name.

## Gallery and tests

`examples/gallery` shows every component on one of its pages. The tests use it:

- `tests/qml/tst_create.qml` creates every component of the flavor and fails on any warning.
- `tests/qml/tst_controls.qml` checks the properties the apps use: combo box value, text field `enter`, switch,
  slider limits, list item `clicked`, clipboard, styler values.
- `tests/tst_gallery.cpp` opens every page of the gallery and fails on any QML warning.

```bash
cmake -S . -B build -DFLAVOR=kirigami
cmake --build build
QT_QPA_PLATFORM=offscreen ctest --test-dir build --output-on-failure
```

Ubuntu Touch (`-DFLAVOR=uuitk`, Qt 5.15 and Lomiri) needs a display and a session bus, and `Nemo.DBus` from
nemo-qml-plugin-dbus for `PopupPL`:

```bash
xvfb-run -a dbus-run-session -- ctest --test-dir build --output-on-failure
```

`.github/workflows/tests.yml` runs both on every push and pull request; `sailfishos.yml` builds the Silica gallery.

`GALLERY_SCREENSHOTS=DIR build/examples/gallery/platform-components-gallery` saves a picture of every page and quits.
Silica builds only in its SDK: `sb2 -t TARGET cmake -S . -B build -DFLAVOR=silica -DBUILD_TESTING=OFF`. Its Qt 5.6
has no Qt Quick Test headers, so the tests do not build there.

## License

GPL-3.0-or-later, as the files say in their headers; see `LICENSE`.
