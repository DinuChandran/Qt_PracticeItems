# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appCustomWindow_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appCustomWindow_autogen.dir\\ParseCache.txt"
  "appCustomWindow_autogen"
  )
endif()
