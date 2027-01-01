#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-only
# Bootstrap the Ubuntu 20.04 backwards-compatibility build environment once,
# at container image build time, instead of on every CI run.
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

apt-get update
apt-get install -y --no-install-recommends \
    ca-certificates wget git software-properties-common gnupg \
    build-essential ninja-build pkg-config python3 python-is-python3

add-apt-repository -y universe
add-apt-repository -y ppa:ubuntu-toolchain-r/test

apt-get update
apt-get install -y --no-install-recommends \
    libasound2-dev libjack-jackd2-dev ladspa-sdk libcurl4-openssl-dev \
    libfreetype6-dev libfontconfig1-dev \
    libx11-dev libxcomposite-dev libxcursor-dev libxext-dev \
    libxinerama-dev libxrandr-dev libxrender-dev \
    libxcb1-dev libxcb-keysyms1-dev libcairo2-dev zlib1g-dev zip \
    libgtk-3-dev libwebkit2gtk-4.0-dev \
    libglu1-mesa-dev mesa-common-dev \
    libpipewire-0.3-dev libpulse-dev \
    xvfb xauth fonts-dejavu-core fonts-inter \
    gcc-11 g++-11

rm -rf /var/lib/apt/lists/*

CMAKE_VERSION="${CMAKE_VERSION:-3.25.0}"
CMAKE_URL="https://github.com/Kitware/CMake/releases/download/v${CMAKE_VERSION}"
CMAKE_TARBALL="cmake-${CMAKE_VERSION}-linux-x86_64.tar.gz"

cd /tmp
wget -q "${CMAKE_URL}/cmake-${CMAKE_VERSION}-SHA-256.txt" -O cmake-sha256.txt
wget -q "${CMAKE_URL}/${CMAKE_TARBALL}" -O "${CMAKE_TARBALL}"
grep -F " ${CMAKE_TARBALL}" cmake-sha256.txt | sha256sum -c -

tar -xzf "${CMAKE_TARBALL}" -C /opt
ln -s "/opt/cmake-${CMAKE_VERSION}-linux-x86_64" /opt/cmake
ln -s /opt/cmake/bin/cmake /usr/local/bin/cmake
ln -s /opt/cmake/bin/ctest /usr/local/bin/ctest
ln -s /opt/cmake/bin/cpack /usr/local/bin/cpack
rm -f cmake-sha256.txt "${CMAKE_TARBALL}"
