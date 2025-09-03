# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appWeatherSelector_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appWeatherSelector_autogen.dir\\ParseCache.txt"
  "appWeatherSelector_autogen"
  )
endif()
