#pragma once

#include <QString>

// Messages from the test environment, not from the components: the tests do not fail on them
inline bool isKnownMessage(const QString &message)
{
    // Kirigami PageRow creates a page pushed as a URL with a QtObject parent; every Kirigami app gets it
    if (message.endsWith("Created graphical object was not placed in the graphics scene."))
        return true;
    // Lomiri measures frames; under emulation (qemu, CI) every frame is slow
    if (message.contains("[PERFORMANCE]"))
        return true;
    // Lomiri Content Hub has no service outside a phone session
    if (message.contains("com.lomiri.content.dbus.Service"))
        return true;
    // a container or CI runner has no user session
    if (message.startsWith("QStandardPaths: XDG_RUNTIME_DIR not set"))
        return true;
    return false;
}
