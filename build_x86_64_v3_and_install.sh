#!/usr/bin/env bash

# compile to x86_64_v3 script

# build ninja build files
cmake -B build -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_FLAGS="-march=x86-64-v3 -O2" \
    -DCMAKE_CXX_FLAGS="-march=x86-64-v3 -O2" \
    -DCMAKE_INSTALL_PREFIX=/usr

# compile from ninja build files
cmake --build build -j "$(nproc)"

# install to system
printf 'Installing...\n'
sudo cmake --install build
