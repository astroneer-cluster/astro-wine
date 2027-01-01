# Wine runtime SPEC

This repository builds the Wine base images for [astro-game-server](https://github.com/astroneer-cluster/astro-game-server). An image contains Wine and, on arm64, Box64. The launcher, the game and worlds are not part of it.

## Image contract

| Item | Contract |
| --- | --- |
| Base | Debian trixie, pinned by digest |
| Wine | Kron4ek staging TkG WoW64 builds 10.19, 11.19 and 11.23, each verified by SHA-256 |
| Box64 | arm64 only, verified by SHA-256 |
| Paths | `/opt/wine/bin`, `/usr/local/bin/wine` and on arm64 `/usr/local/bin/box64` |
| Platforms | `linux/amd64` and `linux/arm64` |
| Tag | `<Wine version>-<full commit>` |

Wine 11.20 crashes in `wineboot` on both architectures. [Upstream regression](https://github.com/Kron4ek/Wine-Builds/releases/tag/11.20)

## Checks

[check.sh](../check.sh) runs without a network as an unprivileged user. It checks the Wine version, creates a prefix, runs a Windows command and waits until the registry is written. Every pull request and every push to `main` runs it for all three versions on native amd64 and arm64 runners.

The [candidate workflow](https://github.com/astroneer-cluster/astro-game-server/actions/workflows/wine-candidates.yml) of astro-game-server checks game images and lifecycle behavior separately from these base image tests.

## Publication

A manual run of the [workflow](../.github/workflows/wine.yml) on `main` publishes each version for both platforms. Pull requests and pushes publish nothing.

## Game image and rollout

[Astroneer Game Server v0.1.1](https://github.com/astroneer-cluster/astro-game-server/releases/tag/v0.1.1) uses Wine 11.23 at `sha256:b635b47688d3245e83154538ae4b8452bd5ee26d400a03e82fe67b46d4616caf`.

The [performance trial](https://github.com/astroneer-cluster/astro-game-server/blob/main/docs/wine-benchmark.md) compares identical disposable worlds under player load and records average FPS, CPU, save stalls and the actual use of NTsync. A rollout also needs a Steam join and a recovered save. Results belong in [astro-wine #1](https://github.com/astroneer-cluster/astro-wine/issues/1). The K3s rollout is tracked in [astroneeer-cluster #49](https://github.com/astroneer-cluster/astroneeer-cluster/issues/49).
