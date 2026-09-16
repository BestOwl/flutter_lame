# The Flutter tooling requires that developers have CMake 3.10 or later
# installed. You should not increase this version, as doing so will cause
# the plugin to fail to compile for some customers of the plugin.
cmake_minimum_required(VERSION 3.10)

project(flutter_lame_library VERSION 0.0.1 LANGUAGES C)

add_subdirectory(lame)
target_compile_definitions(mp3lame PUBLIC DART_SHARED_LIB)

if (ANDROID)
  # Android 15+ may run with 16 KB memory pages. The default 4 KB max page size
  # would make libmp3lame.so unloadable there, so link it 16 KB aligned.
  target_link_options(mp3lame PRIVATE "-Wl,-z,max-page-size=16384")
endif()
