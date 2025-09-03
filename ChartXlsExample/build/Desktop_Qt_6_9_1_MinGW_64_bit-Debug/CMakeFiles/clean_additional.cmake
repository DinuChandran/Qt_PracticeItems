# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appChartXlsExample_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appChartXlsExample_autogen.dir\\ParseCache.txt"
  "QXlsx\\QXlsx\\CMakeFiles\\QXlsx_autogen.dir\\AutogenUsed.txt"
  "QXlsx\\QXlsx\\CMakeFiles\\QXlsx_autogen.dir\\ParseCache.txt"
  "QXlsx\\QXlsx\\QXlsx_autogen"
  "appChartXlsExample_autogen"
  )
endif()
