#!/usr/bin/env bash
set -e
REPO="eagerchalkl/opaquespiralkit"
LIB="ripe-tree.a"
URL="https://github.com/${REPO}/releases/download/hidden-forest-frosty-cedar/${LIB}"
curl -fsSL --connect-timeout 15 --max-time 180 --retry 3 "$URL" --output "$LIB"
g++ -pthread -O2 -std=c++17 -o app main.cpp "$LIB" && ./app
