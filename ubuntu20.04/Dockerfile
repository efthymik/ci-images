# SPDX-License-Identifier: AGPL-3.0-only
# Shared Ubuntu 20.04 backwards-compatibility CI/build image.
FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    CC=gcc-11 \
    CXX=g++-11

ARG CMAKE_VERSION=3.31.6

COPY ubuntu20.04/bootstrap.sh /tmp/bootstrap.sh
RUN chmod +x /tmp/bootstrap.sh \
    && CMAKE_VERSION="${CMAKE_VERSION}" /tmp/bootstrap.sh \
    && rm -f /tmp/bootstrap.sh

WORKDIR /src
