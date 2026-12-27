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

### What the app provides

- `app.<flavor>/Styler.qml`: extends `StylerPL` with the app's own icons and values. Create it as the global `styler`.
- `app.silica/CoverPage.qml`: the Sailfish OS cover. The Silica `ApplicationWindowPL` loads it from `../app`.
- Global `app`: the `ApplicationWindowPL` of the app, with its `id: app`.

`StylerPL` has the theme values (fonts, colors, sizes) and the icons the components use. An app that needs another
value adds it in its `Styler.qml`, or sets a different value there.

On Ubuntu Touch, `PopupPL` sends notifications with `Qt.application.name`. Its icon is
`share/icons/hicolor/172x172/apps/<styler.appIconName>.png`; set `appIconName` when the file has another name.
