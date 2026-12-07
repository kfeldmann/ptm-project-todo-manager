#!/bin/bash

set -e

DS="$(date +%Y%m%d%H%M)"
PROJ_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

cd "$PROJ_DIR"

#  target/{aarch64-apple-darwin,x86_64-apple-darwin,x86_64-unknown-linux-musl}/release/{ptm,ptm-sync,md,enc}
tar -czf "ptm-binaries-${DS}.tgz" \
  target/{x86_64-apple-darwin,x86_64-unknown-linux-musl}/release/{ptm,ptm-sync,md,enc}

ls -l "ptm-binaries-${DS}.tgz"
