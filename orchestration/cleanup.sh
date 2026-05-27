#!/bin/bash

set -euo pipefail

source orchestration/utils.sh

RAW_DIR="$ROOT_DIR/data/raw"
ARCHIVE_DIR="$ROOT_DIR/data/archive"

mkdir -p "$ARCHIVE_DIR"

shopt -s nullglob

FILES=("$RAW_DIR"/*.csv)

if [ ${#FILES[@]} -gt 0 ]
then
    mv "${FILES[@]}" "$ARCHIVE_DIR/"
fi

log_info "Cleanup completed"