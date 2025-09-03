# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appJsonHandler_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appJsonHandler_autogen.dir\\ParseCache.txt"
  "appJsonHandler_autogen"
  )
endif()
