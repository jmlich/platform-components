#include "knownmessages.h"

#include <QCoreApplication>
#include <QtQuickTest>

// Runs tests/qml/tst_*.qml, see CMakeLists.txt.
// Qt 6.3 and later fail a test on a warning with failOnWarning() in the QML tests. Before Qt 6.3 the warnings are
// collected here and fail the run at the end.
static QStringList warnings;
static QtMessageHandler previousHandler = nullptr;

static void collectWarnings(QtMsgType type, const QMessageLogContext &context, const QString &message)
{
    if (type != QtDebugMsg && type != QtInfoMsg && !isKnownMessage(message))
        warnings << message;
    if (previousHandler)
        previousHandler(type, context, message);
    else
        fprintf(stderr, "%s\n", qPrintable(message));
}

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

int main(int argc, char **argv)
{
#if QT_VERSION < QT_VERSION_CHECK(6, 3, 0)
    previousHandler = qInstallMessageHandler(collectWarnings);
#endif
    Setup setup;
    int result = quick_test_main_with_setup(argc, argv, "components", QUICK_TEST_SOURCE_DIR, &setup);
    if (!warnings.isEmpty()) {
        fprintf(stderr, "FAIL: %d warnings from the components:\n%s\n", int(warnings.size()),
                qPrintable(warnings.join("\n")));
        result = result ? result : 1;
    }
    return result;
}

#include "tst_components.moc"
