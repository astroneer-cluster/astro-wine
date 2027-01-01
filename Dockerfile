# syntax=docker/dockerfile:1
ARG WINE_VERSION=10.19
FROM scratch AS wine-10.19
ADD --checksum=sha256:68e0f615621f55c63cfc45c5b5fddca8bdd86de0816a02d51ff7e26a979230d2 https://github.com/Kron4ek/Wine-Builds/releases/download/10.19/wine-10.19-staging-tkg-amd64-wow64.tar.xz /wine.tar.xz

FROM scratch AS wine-11.19
ADD --checksum=sha256:c6a67b5c4629a72a340d6507e4ab5250ffd96eecb924ecfe4806e8f559160944 https://github.com/Kron4ek/Wine-Builds/releases/download/11.19/wine-11.19-staging-tkg-amd64-wow64.tar.xz /wine.tar.xz

FROM scratch AS wine-11.23
ADD --checksum=sha256:ff46fd9db0feeeadef682062eabfece270e3ef5da910a7092725a18505c07ab8 https://github.com/Kron4ek/Wine-Builds/releases/download/11.23/wine-11.23-staging-tkg-amd64-wow64.tar.xz /wine.tar.xz

FROM wine-${WINE_VERSION} AS archive
FROM scratch AS box64
ADD --checksum=sha256:7505c26b4b93bc1d3e59cab59202278d1853d3c425107815c1913b07c4c76ab3 https://pi-apps-coders.github.io/box64-debs/debian/box64-generic-arm_0.4.5+20261210T215900.f95d1e6-1_arm64.deb /box64.deb

FROM debian:trixie@sha256:2dc419c6d7fe3dad0a2f9fd469c34cc90b0f9ba642d8fde837fe3d7d34a0e7f1 AS runtime
ARG WINE_VERSION
ARG SOURCE_REVISION
LABEL org.opencontainers.image.source="https://github.com/astroneer-cluster/astro-wine" \
      org.opencontainers.image.revision=$SOURCE_REVISION \
      org.opencontainers.image.version=$WINE_VERSION
RUN --mount=type=bind,from=archive,source=/wine.tar.xz,target=/tmp/wine.tar.xz \
    apt-get update && apt-get install -y --no-install-recommends \
        ca-certificates libfreetype6 libfontconfig1 libvulkan1 libusb-1.0-0 libudev1 libgnutls30t64 libunwind8 libx11-6 libxext6 xz-utils \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir /opt/wine \
    && tar -xJf /tmp/wine.tar.xz --strip-components=1 -C /opt/wine \
    && ln -s /opt/wine/bin/wine /usr/local/bin/wine

FROM runtime AS runtime-amd64
FROM runtime AS runtime-arm64
RUN --mount=type=bind,from=box64,source=/box64.deb,target=/tmp/box64.deb \
    dpkg-deb -x /tmp/box64.deb / && test -x /usr/local/bin/box64

FROM runtime-${TARGETARCH}
