# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appSlider_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appSlider_autogen.dir\\ParseCache.txt"
  "appSlider_autogen"
  )
endif()
