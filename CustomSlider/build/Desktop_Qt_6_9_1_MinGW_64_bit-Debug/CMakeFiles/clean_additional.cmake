# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appCustomSlider_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appCustomSlider_autogen.dir\\ParseCache.txt"
  "appCustomSlider_autogen"
  )
endif()
