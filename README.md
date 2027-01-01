# astro-wine

[![Wine runtime](https://github.com/astroneer-cluster/astro-wine/actions/workflows/wine.yml/badge.svg?branch=main)](https://github.com/astroneer-cluster/astro-wine/actions/workflows/wine.yml)
[![Docker image](https://img.shields.io/badge/GHCR-astro--wine-2496ED?logo=docker&logoColor=white)](https://github.com/astroneer-cluster/astro-wine/pkgs/container/astro-wine)
[![Platforms](https://img.shields.io/badge/platforms-linux%2Famd64%20%7C%20linux%2Farm64-555)](https://github.com/astroneer-cluster/astro-wine/pkgs/container/astro-wine)
[![GitHub issues](https://img.shields.io/github/issues/astroneer-cluster/astro-wine)](https://github.com/astroneer-cluster/astro-wine/issues)
[![Sponsor](https://img.shields.io/badge/Sponsor-%E2%9D%A4-ea4aaa?logo=githubsponsors)](https://github.com/sponsors/smallmiro)

Wine base images for ASTRONEER dedicated servers on Linux amd64 and arm64. [Astroneer Game Server v0.1.1](https://github.com/astroneer-cluster/astro-game-server/releases/tag/v0.1.1) uses Wine 11.23. Use the game image to run a server.

## Pull an image

Each tag consists of the Wine version and the commit.

```sh
docker pull ghcr.io/astroneer-cluster/astro-wine:10.19-368c45c62e8e68755d0bca62a61145accdf1a2fe
docker pull ghcr.io/astroneer-cluster/astro-wine:11.19-368c45c62e8e68755d0bca62a61145accdf1a2fe
docker pull ghcr.io/astroneer-cluster/astro-wine:11.23-371ea55605b9ab17c7697c4c9c5aff291516935e
```

## Build and check

Run these commands on Linux with Docker. They build one version for the architecture of the host.

```sh
docker build --build-arg WINE_VERSION=11.23 -t astro-wine:local .
bash check.sh astro-wine:local 11.23
```

To publish all three versions, start the [Wine runtime workflow](https://github.com/astroneer-cluster/astro-wine/actions/workflows/wine.yml) by hand on `main`.

## Documents

| Document | Contents |
| --- | --- |
| [SPEC](docs/SPEC.md) | Image contents, checks, publication and the conditions for use in a game image |
| [Performance trial](https://github.com/astroneer-cluster/astro-game-server/blob/main/docs/wine-benchmark.md) | How to compare the Wine versions with a real game |

Report problems in the [issue tracker](https://github.com/astroneer-cluster/astro-wine/issues).
