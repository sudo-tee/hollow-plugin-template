#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
ref=${1:-v0.4.2}
mkdir -p types
tmp=$(mktemp types/hollow.lua.XXXXXX)
trap 'rm -f "$tmp"' EXIT
curl --fail --silent --show-error --location \
  "https://raw.githubusercontent.com/sudo-tee/hollow/$ref/types/hollow.lua" \
  --output "$tmp"
mv "$tmp" types/hollow.lua
