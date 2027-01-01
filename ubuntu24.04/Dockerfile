# SPDX-License-Identifier: AGPL-3.0-only
# Shared Ubuntu 24.04 CI/build image.
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8

RUN apt-get update && apt-get install -y --no-install-recommends \
        ca-certificates git cmake ninja-build g++ pkg-config python3 binutils \
        libcairo2-dev libx11-dev fonts-inter xvfb \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src
