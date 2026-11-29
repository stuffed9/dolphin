# Copies the bundled embeddable Python next to the Dolphin executables (Windows only).
# Replaces the PyEmbed.props step of the old Visual Studio build.
#
# Usage: cmake -DSRC=<Externals/python/x64/embed> -DDST=<runtime output dir> -DCONFIG=<config>
#              -P CopyPythonEmbed.cmake
#
# DLLs go next to the executable. Extension modules (.pyd) and the stdlib zip go into
# python-embed/, which is where PyScriptingBackend points the interpreter's home and path.

file(GLOB dlls "${SRC}/*.dll")
file(GLOB pyds "${SRC}/*.pyd")

if(NOT CONFIG STREQUAL "Debug")
  list(FILTER dlls EXCLUDE REGEX "_d\\.dll$")
  list(FILTER pyds EXCLUDE REGEX "_d\\.pyd$")
endif()

# The bundled VC++ runtime is older than the one Dolphin is compiled against. A copy next to the
# executable would take precedence over the system one, so leave it out.
list(FILTER dlls EXCLUDE REGEX "/vcruntime[^/]*\\.dll$")

file(MAKE_DIRECTORY "${DST}/python-embed")

foreach(f IN LISTS dlls)
  get_filename_component(name "${f}" NAME)
  file(COPY_FILE "${f}" "${DST}/${name}" ONLY_IF_DIFFERENT)
endforeach()

foreach(f IN LISTS pyds)
  get_filename_component(name "${f}" NAME)
  file(COPY_FILE "${f}" "${DST}/python-embed/${name}" ONLY_IF_DIFFERENT)
endforeach()

file(GLOB stdlib_zip "${SRC}/python*.zip")
foreach(f IN LISTS stdlib_zip)
  get_filename_component(name "${f}" NAME)
  file(COPY_FILE "${f}" "${DST}/python-embed/${name}" ONLY_IF_DIFFERENT)
endforeach()
