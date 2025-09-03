# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appCasestudychart_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appCasestudychart_autogen.dir\\ParseCache.txt"
  "appCasestudychart_autogen"
  )
endif()
