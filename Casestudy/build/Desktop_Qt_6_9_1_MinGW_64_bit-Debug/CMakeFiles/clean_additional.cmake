# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appCasestudy_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appCasestudy_autogen.dir\\ParseCache.txt"
  "appCasestudy_autogen"
  )
endif()
