# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appAnimationRect_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appAnimationRect_autogen.dir\\ParseCache.txt"
  "appAnimationRect_autogen"
  )
endif()
