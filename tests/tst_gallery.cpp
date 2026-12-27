#include <QQmlApplicationEngine>
#include <QQuickWindow>
#include <QtTest>

// Opens every page of the gallery and fails on any QML warning
static QStringList messages;

static void collectMessages(QtMsgType type, const QMessageLogContext &, const QString &message)
{
    // Kirigami PageRow creates a page pushed as a URL with a QtObject parent; every Kirigami app gets it
    if (message.endsWith("Created graphical object was not placed in the graphics scene."))
        return;
    if (type != QtDebugMsg && type != QtInfoMsg)
        messages << message;
}

class TestGallery : public QObject {
    Q_OBJECT

private slots:
    void init();
    void openEveryPage();

private:
    QQmlApplicationEngine *engine = nullptr;
    QQuickWindow *window = nullptr;
};

void TestGallery::init()
{
    // ApplicationWindowPL keeps its size in Settings, which needs the names
    QCoreApplication::setOrganizationName("platform-components");
    QCoreApplication::setApplicationName("tst_gallery");
    messages.clear();
    qInstallMessageHandler(collectMessages);
    engine = new QQmlApplicationEngine(this);
    engine->load(QUrl("qrc:/qml/main.qml"));
    QVERIFY2(!engine->rootObjects().isEmpty(), qPrintable(messages.join("\n")));
    window = qobject_cast<QQuickWindow *>(engine->rootObjects().first());
    QVERIFY(window);
}

void TestGallery::openEveryPage()
{
    QObject *pages = window->property("pages").value<QObject *>();
    QVERIFY(pages);
    QTRY_VERIFY(pages->property("currentItem").value<QObject *>());
    QCOMPARE(pages->property("currentIndex").toInt(), 0);

    const QVariantList galleryPages = window->property("galleryPages").toList();
    QVERIFY(galleryPages.size() > 0);
    for (int i = 0; i < galleryPages.size(); i++) {
        const QString title = galleryPages.at(i).toMap().value("title").toString();
        QMetaObject::invokeMethod(window, "openPage", Q_ARG(QVariant, i));
        QTRY_COMPARE_WITH_TIMEOUT(pages->property("currentIndex").toInt(), 1, 2000);
        QObject *page = pages->property("currentItem").value<QObject *>();
        QVERIFY(page);
        QCOMPARE(page->property("title").toString(), title);
        QTest::qWait(200);

        QMetaObject::invokeMethod(window, "closePage");
        QTRY_COMPARE(pages->property("currentIndex").toInt(), 0);
    }
    qInstallMessageHandler(nullptr);
    QVERIFY2(messages.isEmpty(), qPrintable("QML warnings:\n" + messages.join("\n")));
}

QTEST_MAIN(TestGallery)
#include "tst_gallery.moc"
