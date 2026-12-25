#!/bin/bash
set -euo pipefail
image=$1
version=$2
docker run --rm --network none --user 1000:1000 \
    "$image" bash -euc '
    export HOME=$(mktemp -d)
    export WINEPREFIX="$HOME/prefix"
    mkdir "$WINEPREFIX"
    wine=(/opt/wine/bin/wine)
    if [[ $(uname -m) == aarch64 ]]; then
        wine=(/usr/local/bin/box64 "${wine[@]}")
    fi
    "${wine[@]}" --version | grep -F "wine-$1."
    "${wine[@]}" wineboot -i
    test -s "$WINEPREFIX/system.reg"
    "${wine[@]}" cmd /c echo astro-wine-ready | grep -F astro-wine-ready
' check "$version"
