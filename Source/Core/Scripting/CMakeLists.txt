add_library(scripting
  ScriptingEngine.cpp
  ScriptingEngine.h
  Python/PyScriptingBackend.cpp
  Python/PyScriptingBackend.h
  Python/Modules/controllermodule.cpp
  Python/Modules/controllermodule.h
  Python/Modules/doliomodule.cpp
  Python/Modules/doliomodule.h
  Python/Modules/dolphinmodule.cpp
  Python/Modules/dolphinmodule.h
  Python/Modules/eventmodule.cpp
  Python/Modules/eventmodule.h
  Python/Modules/emulationmodule.cpp
  Python/Modules/emulationmodule.h
  Python/Modules/guimodule.cpp
  Python/Modules/guimodule.h
  Python/Modules/memorymodule.cpp
  Python/Modules/memorymodule.h
  Python/Modules/registersmodule.cpp
  Python/Modules/registersmodule.h
  Python/Modules/savestatemodule.cpp
  Python/Modules/savestatemodule.h
  Python/Utils/as_py_func.h
  Python/Utils/convert.h
  Python/Utils/fmt.h
  Python/Utils/invoke.h
  Python/Utils/module.h
  Python/Utils/object_wrapper.cpp
  Python/Utils/object_wrapper.h
)

# On Windows, default to the bundled Python (Externals/python), which is what gets deployed next
# to the executables and what PyScriptingBackend expects (python312.zip).
# Passing -DPython3_INCLUDE_DIR/-DPython3_LIBRARY (or -DPython3_ROOT_DIR) still takes precedence.
set(PYTHON_BUNDLED_DIR "${CMAKE_SOURCE_DIR}/Externals/python/x64")
if(WIN32 AND NOT Python3_ROOT_DIR AND EXISTS "${PYTHON_BUNDLED_DIR}/libs/python312.lib")
  set(Python3_INCLUDE_DIR "${PYTHON_BUNDLED_DIR}/include" CACHE PATH "Python 3 include directory")
  set(Python3_LIBRARY "${PYTHON_BUNDLED_DIR}/libs/python312.lib" CACHE FILEPATH "Python 3 library")
endif()

find_package(Python3 REQUIRED COMPONENTS Development)
include_directories(${Python3_INCLUDE_DIRS})
# TODO imgui shouldn't be here
target_link_libraries(scripting PRIVATE ${Python3_LIBRARIES} imgui core)

# On Windows, deploy the bundled embeddable Python next to the executables.
# Every executable links scripting (through core), so they all depend on this.
set(PYTHON_EMBED_DIR "${PYTHON_BUNDLED_DIR}/embed")
if(WIN32 AND EXISTS "${PYTHON_EMBED_DIR}")
  add_custom_target(python_embed
    COMMAND "${CMAKE_COMMAND}"
            "-DSRC=${PYTHON_EMBED_DIR}"
            "-DDST=${CMAKE_RUNTIME_OUTPUT_DIRECTORY}"
            "-DCONFIG=$<CONFIG>"
            -P "${CMAKE_CURRENT_SOURCE_DIR}/CopyPythonEmbed.cmake"
    COMMENT "Copying embedded Python"
    VERBATIM
  )
  add_dependencies(scripting python_embed)
endif()
