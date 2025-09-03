# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appLogoProject_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appLogoProject_autogen.dir\\ParseCache.txt"
  "appLogoProject_autogen"
  )
endif()
