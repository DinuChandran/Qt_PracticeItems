# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appDatabaseExample_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appDatabaseExample_autogen.dir\\ParseCache.txt"
  "appDatabaseExample_autogen"
  )
endif()
