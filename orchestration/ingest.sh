#!/bin/bash

set -euo pipefail

source orchestration/utils.sh

SOURCE="$ROOT_DIR/sample_data"
DEST="$ROOT_DIR/data/raw"

mkdir -p "$DEST"

shopt -s nullglob

FILES=("$SOURCE"/*.csv)

if [ ${#FILES[@]} -eq 0 ]
then
    exit_failure "No CSV files found in sample_data"
fi

cp "${FILES[@]}" "$DEST/"

log_info "Ingestion completed successfully"
