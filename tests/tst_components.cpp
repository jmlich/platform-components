#include <QCoreApplication>
#include <QtQuickTest>

// Runs tests/qml/tst_*.qml, see CMakeLists.txt
class Setup : public QObject {
    Q_OBJECT

public slots:
    void applicationAvailable()
    {
        // ApplicationWindowPL keeps its size in Settings, which needs the names
        QCoreApplication::setOrganizationName("platform-components");
        QCoreApplication::setApplicationName("tst_components");
    }
};

QUICK_TEST_MAIN_WITH_SETUP(components, Setup)
#include "tst_components.moc"
