#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QIcon>

int main(int argc, char *argv[])
{
    qputenv("QT_QUICK_CONTROLS_IGNORE_CUSTOMIZATION_WARNINGS", "1");

    QGuiApplication app(argc, argv);
    app.setWindowIcon(QIcon(":/qt/qml/interface/icons/app/spiros.png")); ///Dock / taskbar icon on Ubuntu, macOS takes it from the .icns

    QQmlApplicationEngine engine;

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("interface", "Main");

    return QGuiApplication::exec();
}
