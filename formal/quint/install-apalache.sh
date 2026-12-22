#!/usr/bin/env bash
# Quint 0.35.0's downloader expects the tar 7 streaming API.
set -euo pipefail
home=${QUINT_HOME:-"$HOME/.quint"}
version=0.62.4
digest=8ac8488422c30d552735bae11b92a2d014d8e02e8608702acc08f9a2d8a9abb2
dist="$home/apalache-dist-$version"
if [[ -x "$dist/apalache/bin/apalache-mc" ]]; then
    exit 0
fi

mkdir -p "$dist"
staging=$(mktemp -d "$dist/.install.XXXXXX")
trap 'rm -rf "$staging"' EXIT
curl --fail --location --retry 2 --max-time 120 --silent --show-error \
    "https://github.com/apalache-mc/apalache/releases/download/v$version/apalache.tgz" \
    --output "$staging/apalache.tgz"
(
    cd "$staging"
    printf '%s  apalache.tgz\n' "$digest" | shasum -a 256 --check
    tar -xzf apalache.tgz
    test -x apalache/bin/apalache-mc
)
if [[ -e "$dist/apalache" ]]; then
    echo "Cannot install over existing directory $dist/apalache" >&2
    exit 1
fi
mv "$staging/apalache" "$dist/apalache"
