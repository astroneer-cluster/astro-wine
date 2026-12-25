#!/bin/bash
set -euo pipefail
image=$1
version=$2
docker run --rm --network none --user nobody \
    "$image" bash -euc '
    export HOME=$(mktemp -d)
    export WINEPREFIX="$HOME/prefix"
    mkdir "$WINEPREFIX"
    wine=(/opt/wine/bin/wine)
    if [[ $(uname -m) == aarch64 ]]; then
        wine=(/usr/local/bin/box64 "${wine[@]}")
    fi
    "${wine[@]}" --version | grep -F "wine-$1."
    echo "Initializing prefix"
    "${wine[@]}" wineboot
    echo "Running Windows command"
    "${wine[@]}" cmd /c echo astro-wine-ready | grep -F astro-wine-ready
    echo "Waiting for Wine to flush the registry"
    "${wine[@]:0:${#wine[@]}-1}" /opt/wine/bin/wineserver -w
    test -s "$WINEPREFIX/system.reg"
' check "$version"
