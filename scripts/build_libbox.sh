#!/usr/bin/env bash
# Builds Frameworks/Libbox from SagerNet/sing-box.
# TARGET defaults to the arm64 iOS Simulator; use e.g. TARGET=ios/arm64 for devices
# or TARGET= (empty) for every Apple target.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SING_BOX_REPO="${SING_BOX_REPO:-https://github.com/SagerNet/sing-box.git}"
SING_BOX_REF="${SING_BOX_REF:-cabe4b2386ce26fac20e9309bc1e59d45e84170d}"
SING_BOX_DIR="${SING_BOX_DIR:-$ROOT/build/sing-box}"
TARGET="${TARGET-ios/simulator/arm64}"

if [[ ! -d "$SING_BOX_DIR/.git" ]]; then
  git clone "$SING_BOX_REPO" "$SING_BOX_DIR"
fi
git -C "$SING_BOX_DIR" fetch --depth 1 origin "$SING_BOX_REF"
git -C "$SING_BOX_DIR" checkout --detach FETCH_HEAD

export GOTOOLCHAIN=local
export GOPROXY="${GOPROXY:-https://proxy.golang.org,direct}"
make -C "$SING_BOX_DIR" lib_apple TARGET="$TARGET" OUT="$ROOT/Frameworks"
