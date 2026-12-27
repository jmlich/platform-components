# platform_components_qrc(<out_var> <flavor> <prefix>)
#
# Writes platform-<flavor>.qrc into the current binary directory. It maps src/platform.<flavor>/*.qml to
# <prefix>/platform/, e.g. prefix "qml/components" gives qrc:/qml/components/platform/PagePL.qml.
# <out_var> gets the path of the .qrc file; add it to the sources of the target.

set(PLATFORM_COMPONENTS_SOURCE_DIR "${CMAKE_CURRENT_LIST_DIR}/../src")

function(platform_components_qrc out_var flavor prefix)
    set(dir "${PLATFORM_COMPONENTS_SOURCE_DIR}/platform.${flavor}")
    if(NOT IS_DIRECTORY "${dir}")
        message(FATAL_ERROR "No platform components for flavor '${flavor}' in ${dir}")
    endif()
    file(GLOB files CONFIGURE_DEPENDS RELATIVE "${dir}" "${dir}/*.qml")
    list(SORT files)
    set(qrc "${CMAKE_CURRENT_BINARY_DIR}/platform-${flavor}.qrc")
    set(text "<RCC>\n    <qresource prefix=\"/\">\n")
    foreach(file IN LISTS files)
        get_filename_component(path "${dir}/${file}" REALPATH)
        string(APPEND text "        <file alias=\"${prefix}/platform/${file}\">${path}</file>\n")
    endforeach()
    string(APPEND text "    </qresource>\n</RCC>\n")
    file(CONFIGURE OUTPUT "${qrc}" CONTENT "${text}" @ONLY)
    set(${out_var} "${qrc}" PARENT_SCOPE)
endfunction()
