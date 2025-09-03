cmake_minimum_required(VERSION 3.10)
project(native_engine)

add_library(
    native_engine
    SHARED
    native_engine.cpp
)

target_include_directories(native_engine PUBLIC .)
