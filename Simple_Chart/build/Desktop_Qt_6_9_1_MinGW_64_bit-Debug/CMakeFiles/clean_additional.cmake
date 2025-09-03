# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appSimple_Chart_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appSimple_Chart_autogen.dir\\ParseCache.txt"
  "appSimple_Chart_autogen"
  )
endif()
