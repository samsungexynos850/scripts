#!/bin/bash

# Export variables for compiling
export PATH=/home/$USER/toolchains/clang/host/linux-x86/clang-r547379/bin/:$PATH
export ARCH=arm64
export LLVM=1
export LLVM_IAS=1

# Enter build directory
cd upstream_exynos850
mkdir out

# Compile kernel
make ARCH=arm64 O=out CC=clang exynos850-a21snsxx_defconfig
make ARCH=arm64 O=out CC=clang savedefconfig
make ARCH=arm64 O=out CC=clang -j64

