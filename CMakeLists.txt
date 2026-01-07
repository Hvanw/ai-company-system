cmake_minimum_required(VERSION 3.15)
project(AICompanySystem CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON) # For IDE support

# ============================================================================
# Directory Configuration (Optional but good practice)
# ============================================================================

set(SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/src)
set(EXECUTABLE_OUTPUT_PATH ${PROJECT_BINARY_DIR}/bin)
file(MAKE_DIRECTORY ${EXECUTABLE_OUTPUT_PATH})

# ============================================================================
# Find required packages
# ============================================================================

find_package(CURL REQUIRED)
find_package(yaml-cpp REQUIRED)

# ============================================================================
# Global Configuration
# ============================================================================

# Include directories
include_directories(
    src
    third_party
    ${CURL_INCLUDE_DIRS}
)

# Use glob_recurse to find all source files in src and subdirectories
file(GLOB_RECURSE SOURCES "src/*.cpp")

# ============================================================================
# Build Main Executable (ai-company-system)
# ============================================================================

add_executable(ai-company-system ${SOURCES})

# Set output directory
set_target_properties(ai-company-system PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY ${EXECUTABLE_OUTPUT_PATH}
)

# Link all necessary libraries
target_link_libraries(ai-company-system PRIVATE
    ${CURL_LIBRARIES}
    yaml-cpp
)

message(STATUS "✓ Main executable configured: ai-company-system")

# ============================================================================
# Compiler Warnings (Recommended to keep)
# ============================================================================

if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU" OR CMAKE_CXX_COMPILER_ID STREQUAL "Clang")
    add_compile_options(-Wall -Wextra -Wpedantic)
endif()

# ============================================================================
# Summary
# ============================================================================

message(STATUS "")
message(STATUS "=== Build Summary ===")
message(STATUS "Main executable: ai-company-system")
message(STATUS "Source files found: ${SOURCES}")
message(STATUS "Output directory: ${EXECUTABLE_OUTPUT_PATH}")
message(STATUS "=====================")

