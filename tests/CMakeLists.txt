find_package(Qt${QT_MAJOR} REQUIRED COMPONENTS QuickTest Test)

# The QML tests run from the build directory: qml/platform is a link to src/platform.<flavor>, as the apps see it.
set(QML_TEST_DIR "${CMAKE_CURRENT_BINARY_DIR}/qml")
file(MAKE_DIRECTORY "${QML_TEST_DIR}")
file(CREATE_LINK "${PLATFORM_COMPONENTS_SOURCE_DIR}/platform.${FLAVOR}" "${QML_TEST_DIR}/platform" SYMBOLIC)
file(GLOB TEST_QML_FILES CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/qml/*.qml")
foreach(file IN LISTS TEST_QML_FILES)
    get_filename_component(name "${file}" NAME)
    file(CREATE_LINK "${file}" "${QML_TEST_DIR}/${name}" SYMBOLIC)
endforeach()

# components.js lists every component of the flavor, for tst_create.qml; helpers without PL are tested through them
file(GLOB COMPONENT_FILES CONFIGURE_DEPENDS RELATIVE "${PLATFORM_COMPONENTS_SOURCE_DIR}/platform.${FLAVOR}"
    "${PLATFORM_COMPONENTS_SOURCE_DIR}/platform.${FLAVOR}/*PL.qml"
    "${PLATFORM_COMPONENTS_SOURCE_DIR}/platform.${FLAVOR}/TruncationModes.qml")
list(SORT COMPONENT_FILES)
list(TRANSFORM COMPONENT_FILES REPLACE "\\.qml$" "")
list(JOIN COMPONENT_FILES "\",\n    \"" COMPONENT_NAMES)
file(CONFIGURE OUTPUT "${QML_TEST_DIR}/components.js" CONTENT ".pragma library\n\nvar names = [\n    \"${COMPONENT_NAMES}\"\n];\n" @ONLY)

add_executable(tst_components tst_components.cpp)
target_compile_definitions(tst_components PRIVATE QUICK_TEST_SOURCE_DIR="${QML_TEST_DIR}")
target_link_libraries(tst_components PRIVATE Qt${QT_MAJOR}::Quick Qt${QT_MAJOR}::QuickTest)
add_test(NAME components COMMAND tst_components)

add_executable(tst_gallery tst_gallery.cpp ${GALLERY_QRC})
target_link_libraries(tst_gallery PRIVATE Qt${QT_MAJOR}::Quick Qt${QT_MAJOR}::Test)
add_test(NAME gallery COMMAND tst_gallery)

# Qt 6 runs offscreen; Qt 5 offscreen has no OpenGL for Lomiri, run ctest under xvfb-run there
if(QT_MAJOR EQUAL 6)
    set_tests_properties(components gallery PROPERTIES ENVIRONMENT "QT_QPA_PLATFORM=offscreen;LC_ALL=C.UTF-8")
else()
    set_tests_properties(components gallery PROPERTIES ENVIRONMENT "LC_ALL=C.UTF-8")
endif()
