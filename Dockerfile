FROM ubuntu:24.04

ARG BUILD_IMAGE_VERSION=1.0.0
LABEL org.opencontainers.image.version="${BUILD_IMAGE_VERSION}" \
      org.opencontainers.image.description="Lisem Linux x86_64 native builder"

ENV DEBIAN_FRONTEND=noninteractive \
    CC=gcc \
    CXX=g++ \
    CARGO_HOME=/opt/cargo \
    RUSTUP_HOME=/opt/rustup \
    PATH=/opt/build-tools/bin:/opt/cargo/bin:${PATH} \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_NO_CACHE_DIR=1

RUN set -eux \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        ccache \
        curl \
        g++ \
        gcc \
        git \
        libc6-dev \
        libfontconfig1-dev \
        libglib2.0-dev \
        libjpeg-dev \
        libpixman-1-dev \
        libpulse-dev \
        libwayland-dev \
        libx11-xcb-dev \
        libxcb-cursor-dev \
        libxcb-randr0-dev \
        libxcb-render0-dev \
        libxcb-shape0-dev \
        libxcb-xfixes0-dev \
        libxcb-xinput-dev \
        libxcb1-dev \
        libxkbcommon-dev \
        libxkbcommon-x11-dev \
        make \
        ninja-build \
        patch \
        patchelf \
        pkg-config \
        python3 \
        python3-venv \
        tar \
    && curl --proto '=https' --tlsv1.2 -fsSL https://sh.rustup.rs \
        | sh -s -- -y --no-modify-path --profile minimal --default-toolchain 1.95.0 \
    && rm -rf /opt/rustup/toolchains/*/share/doc \
              /opt/rustup/toolchains/*/share/man \
              /opt/rustup/toolchains/*/share/zsh \
              /opt/rustup/downloads \
              /opt/rustup/tmp \
    && python3 -m venv /opt/build-tools \
    && /opt/build-tools/bin/python -m pip install --no-cache-dir --no-compile meson==1.10.2 build \
    && apt-get purge -y --auto-remove curl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && find /usr/share/doc -depth -type f ! -name copyright -delete \
    && find /usr/share/doc -depth -type d -empty -delete \
    && rm -rf /usr/share/man/* /usr/share/info/* /usr/share/lintian/*

WORKDIR /workspace

CMD ["bash"]
