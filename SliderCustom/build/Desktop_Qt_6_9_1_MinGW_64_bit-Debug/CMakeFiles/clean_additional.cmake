# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appSliderCustom_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appSliderCustom_autogen.dir\\ParseCache.txt"
  "appSliderCustom_autogen"
  )
endif()
