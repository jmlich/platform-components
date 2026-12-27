# The gallery shows every component. The tests open each of its pages.

platform_components_qrc(PLATFORM_QRC ${FLAVOR} "qml/components")

# app.<flavor>/ goes to qml/components/app/, as in the apps
file(GLOB APP_FILES CONFIGURE_DEPENDS RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}/app.${FLAVOR}"
    "${CMAKE_CURRENT_SOURCE_DIR}/app.${FLAVOR}/*.qml")
set(APP_QRC_TEXT "<RCC>\n    <qresource prefix=\"/\">\n")
foreach(file IN LISTS APP_FILES)
    string(APPEND APP_QRC_TEXT
        "        <file alias=\"qml/components/app/${file}\">${CMAKE_CURRENT_SOURCE_DIR}/app.${FLAVOR}/${file}</file>\n")
endforeach()
file(GLOB_RECURSE QML_FILES CONFIGURE_DEPENDS RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}" "${CMAKE_CURRENT_SOURCE_DIR}/qml/*.qml")
foreach(file IN LISTS QML_FILES)
    string(APPEND APP_QRC_TEXT "        <file alias=\"${file}\">${CMAKE_CURRENT_SOURCE_DIR}/${file}</file>\n")
endforeach()
string(APPEND APP_QRC_TEXT "    </qresource>\n</RCC>\n")
file(CONFIGURE OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/gallery-${FLAVOR}.qrc" CONTENT "${APP_QRC_TEXT}" @ONLY)

set(GALLERY_QRC ${PLATFORM_QRC} "${CMAKE_CURRENT_BINARY_DIR}/gallery-${FLAVOR}.qrc" PARENT_SCOPE)

add_executable(platform-components-gallery main.cpp ${PLATFORM_QRC} "${CMAKE_CURRENT_BINARY_DIR}/gallery-${FLAVOR}.qrc")
target_compile_definitions(platform-components-gallery PRIVATE GALLERY_FLAVOR="${FLAVOR}")
target_link_libraries(platform-components-gallery PRIVATE Qt${QT_MAJOR}::Gui Qt${QT_MAJOR}::Qml Qt${QT_MAJOR}::Quick)

if(FLAVOR STREQUAL "silica")
    # Harbour does not allow libQt5Widgets
    find_package(PkgConfig REQUIRED)
    pkg_check_modules(SAILFISHAPP REQUIRED IMPORTED_TARGET sailfishapp)
    target_compile_definitions(platform-components-gallery PRIVATE GALLERY_SILICA)
    target_link_libraries(platform-components-gallery PRIVATE PkgConfig::SAILFISHAPP)
else()
    find_package(Qt${QT_MAJOR} REQUIRED COMPONENTS Widgets)
    target_link_libraries(platform-components-gallery PRIVATE Qt${QT_MAJOR}::Widgets)
endif()

install(TARGETS platform-components-gallery RUNTIME DESTINATION bin)
