#ifdef GALLERY_SILICA
#include <sailfishapp.h>
#include <QGuiApplication>
#include <QQuickView>
#else
#include <QApplication>
#include <QDir>
#include <QIcon>
#include <QQmlApplicationEngine>
#include <QQuickWindow>
#include <QTimer>
#include <functional>
#include <memory>
#endif

#ifndef GALLERY_SILICA
// GALLERY_SCREENSHOTS=DIR: open every gallery page, save DIR/<flavor>-NN.png and quit
static void takeScreenshots(QQuickWindow *window, const QString &dir)
{
    QDir().mkpath(dir);
    const int count = window->property("galleryPages").toList().size();
    auto shot = [window, dir](const QString &name) {
        window->grabWindow().save(dir + "/" + QStringLiteral(GALLERY_FLAVOR) + "-" + name + ".png");
    };
    auto step = std::make_shared<std::function<void(int)>>();
    *step = [window, count, shot, step](int index) {
        if (index > 0)
            QMetaObject::invokeMethod(window, "closePage");
        if (index == count) {
            QCoreApplication::quit();
            return;
        }
        QMetaObject::invokeMethod(window, "openPage", Q_ARG(QVariant, index));
        QTimer::singleShot(1500, window, [index, shot, step]() {
            shot(QString::number(index + 1).rightJustified(2, '0'));
            (*step)(index + 1);
        });
    };
    QTimer::singleShot(1500, window, [shot, step]() {
        shot("00");
        (*step)(0);
    });
}
#endif

int main(int argc, char *argv[])
{
#ifdef GALLERY_SILICA
    QScopedPointer<QGuiApplication> app(SailfishApp::application(argc, argv));
    QScopedPointer<QQuickView> view(SailfishApp::createView());
    view->setSource(QUrl("qrc:/qml/main.qml"));
    view->show();
    return app->exec();
#else
    QApplication app(argc, argv);
    app.setOrganizationName("platform-components");
    app.setApplicationName("platform-components-gallery");

    QQmlApplicationEngine engine;
    engine.load(QUrl("qrc:/qml/main.qml"));
    if (engine.rootObjects().isEmpty())
        return 1;

    // offscreen (screenshots) has no platform theme: find the icon themes as a desktop does.
    // After load(), because Kirigami sets its own search paths when it loads.
    if (QGuiApplication::platformName() == "offscreen") {
        QStringList paths = QIcon::themeSearchPaths();
        const QStringList dataDirs = qEnvironmentVariable("XDG_DATA_DIRS", "/usr/local/share:/usr/share").split(':');
        for (const QString &dir : dataDirs)
            paths << dir + "/icons";
        QIcon::setThemeSearchPaths(paths);
        QIcon::setFallbackThemeName("breeze");
    }


    QQuickWindow *window = qobject_cast<QQuickWindow *>(engine.rootObjects().first());
    const QString dir = qEnvironmentVariable("GALLERY_SCREENSHOTS");
    if (window && !dir.isEmpty())
        takeScreenshots(window, dir);
    return app.exec();
#endif
}
