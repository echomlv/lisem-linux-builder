FROM ubuntu:24.04

ARG BUILD_IMAGE_VERSION=1.0.0
LABEL org.opencontainers.image.version="${BUILD_IMAGE_VERSION}"

ENV DEBIAN_FRONTEND=noninteractive \
    CARGO_HOME=/opt/cargo \
    RUSTUP_HOME=/opt/rustup \
    PATH=/opt/build-tools/bin:/opt/cargo/bin:${PATH} \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_NO_CACHE_DIR=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        clang \
        curl \
        git \
        libasound2-dev \
        libdbus-1-dev \
        libfontconfig1-dev \
        libglib2.0-dev \
        libjpeg-dev \
        libpixman-1-dev \
        libpulse-dev \
        libsecret-1-dev \
        libssl-dev \
        libvulkan-dev \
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
        lld \
        ninja-build \
        patchelf \
        pkg-config \
        python3 \
        python3-venv \
        tar \
    && curl --proto '=https' --tlsv1.2 -fsSL https://sh.rustup.rs \
        | sh -s -- -y --profile minimal --default-toolchain 1.95.0 \
    && python3 -m venv /opt/build-tools \
    && /opt/build-tools/bin/python -m pip install --no-cache-dir --no-compile meson==1.10.2 build \
    && apt-get purge -y --auto-remove curl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

CMD ["bash"]
