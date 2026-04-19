# Licensed to the Apache Software Foundation (ASF) under one
# or more contributor license agreements.  See the NOTICE file
# distributed with this work for additional information
# regarding copyright ownership.  The ASF licenses this file
# to you under the Apache License, Version 2.0 (the
# "License"); you may not use this file except in compliance
# with the License.  You may obtain a copy of the License at
#
#   http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.

# kiwipedia Codegen only. This can be enabled independently of USE_KIWIPEDIA_RUNTIME to enable
# compilation of kiwipedia modules without requiring kiwipedia to be installed. The compiled modules
# will only be able to be executed using a TVM built with USE_KIWIPEDIA_RUNTIME=ON.

include (FindPackageHandleStandardArgs)

if(USE_KIWIPEDIA_CODEGEN)
    message(STATUS "Build with kiwipedia codegen")
    tvm_file_glob(GLOB COMPILER_KIWIPEDIA_SRCS src/relax/backend/contrib/kiwipedia/*.cc)
    tvm_file_glob(GLOB RUNTIME_KIWIPEDIA_SRCS src/runtime/contrib/kiwipedia/*.cc)
    list(APPEND COMPILER_SRCS ${COMPILER_KIWIPEDIA_SRCS})
    if(NOT USE_KIWIPEDIA_RUNTIME)
	    list(APPEND COMPILER_SRCS ${RUNTIME_KIWIPEDIA_SRCS})
    endif()
endif()

# kiwipedia Runtime
if(USE_KIWIPEDIA_RUNTIME)
    # if(IS_DIRECTORY ${USE_KIWIPEDIA_RUNTIME})
    #     set(KIWIPEDIA_ROOT_DIR ${USE_KIWIPEDIA_RUNTIME})
    # else()
    #     set(KIWIPEDIA_ROOT_DIR "/home/zin/tvm_code/MyCode")
    # endif()
    # message(STATUS "Custom kiwipedia path: " ${KIWIPEDIA_ROOT_DIR})
    
    # find_path(KIWIPEDIA_INCLUDE_DIR My_code.h HINTS ${KIWIPEDIA_ROOT_DIR} PATH_SUFFIXES include)

    # # 在 x86 與 riscv 架構上 TVM 要參考的 library 來源不一樣，需改動
    # find_library(KIWIPEDIA_LIB_DIR MyCode HINTS ${KIWIPEDIA_ROOT_DIR} PATH_SUFFIXES build/x86) # x86
    # #find_library(KIWIPEDIA_LIB_DIR MyCode HINTS ${KIWIPEDIA_ROOT_DIR} PATH_SUFFIXES build/riscv) # riscv

    # message(STATUS "KIWIPEDIA_LIB_DIR: " ${KIWIPEDIA_LIB_DIR})
    # include_directories(${KIWIPEDIA_INCLUDE_DIR})
    # list(APPEND TVM_RUNTIME_LINKER_LIBS ${KIWIPEDIA_LIB_DIR})

    # message(STATUS "Build with kiwipedia runtime")
    # TRT runtime sources
    tvm_file_glob(GLOB RUNTIME_KIWIPEDIA_SRCS src/runtime/contrib/kiwipedia/*.cc)

    list(APPEND RUNTIME_SRCS ${RUNTIME_KIWIPEDIA_SRCS})

    # Set defines
    add_definitions(-DTVM_GRAPH_EXECUTOR_KIWIPEDIA)
endif()
