# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appCustom_Windows_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appCustom_Windows_autogen.dir\\ParseCache.txt"
  "appCustom_Windows_autogen"
  )
endif()
