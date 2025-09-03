# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appTrapezoid_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appTrapezoid_autogen.dir\\ParseCache.txt"
  "appTrapezoid_autogen"
  )
endif()
