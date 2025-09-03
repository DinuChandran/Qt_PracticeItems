# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appFirstQtApp_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appFirstQtApp_autogen.dir\\ParseCache.txt"
  "appFirstQtApp_autogen"
  )
endif()
