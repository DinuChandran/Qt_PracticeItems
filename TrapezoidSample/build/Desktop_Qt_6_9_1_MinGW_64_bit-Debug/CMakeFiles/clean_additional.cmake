# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appTrapezoidSample_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appTrapezoidSample_autogen.dir\\ParseCache.txt"
  "appTrapezoidSample_autogen"
  )
endif()
