# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appGridLayoutAnimation_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appGridLayoutAnimation_autogen.dir\\ParseCache.txt"
  "appGridLayoutAnimation_autogen"
  )
endif()
