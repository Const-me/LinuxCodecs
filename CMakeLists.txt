cmake_minimum_required(VERSION 3.24)
project(Codecs)

# Add debug info to Release builds without touching the optimization level
string(APPEND CMAKE_C_FLAGS_RELEASE   " -g")
string(APPEND CMAKE_CXX_FLAGS_RELEASE " -g")

# Make sure the DLL gets a build ID
string(APPEND CMAKE_SHARED_LINKER_FLAGS " -Wl,--build-id")

# Dependent static libraries
add_subdirectory(FFmpegStatic)
add_subdirectory(ResamplerStatic)
# DLL project which links these static libraries
add_subdirectory(AudioCodecs)