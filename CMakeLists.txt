cmake_minimum_required(VERSION 3.18)

project(platform-components LANGUAGES CXX)

set(FLAVOR "kirigami" CACHE STRING "Platform: kirigami, qtcontrols, silica or uuitk")
if(FLAVOR STREQUAL "kirigami")
    set(QT_MAJOR 6)
elseif(FLAVOR STREQUAL "qtcontrols" OR FLAVOR STREQUAL "silica" OR FLAVOR STREQUAL "uuitk")
    set(QT_MAJOR 5)
else()
    message(FATAL_ERROR "Unsupported flavor '${FLAVOR}'. Use kirigami, qtcontrols, silica or uuitk.")
endif()

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt${QT_MAJOR} REQUIRED COMPONENTS Core Gui Qml Quick)

include(cmake/PlatformComponents.cmake)

add_subdirectory(examples/gallery)

option(BUILD_TESTING "Build the tests" ON)
if(BUILD_TESTING)
    enable_testing()
    add_subdirectory(tests)
endif()
