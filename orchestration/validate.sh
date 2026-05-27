#!/bin/bash

set -euo pipefail

source orchestration/utils.sh

RAW_DIR="$ROOT_DIR/data/raw"

shopt -s nullglob

FILES=("$RAW_DIR"/*.csv)

if [ ${#FILES[@]} -eq 0 ]
then
    exit_failure "No files available for validation"
fi

for file in "${FILES[@]}"
do
    if [ ! -s "$file" ]
    then
        exit_failure "$file is empty"
    fi

    HEADER=$(head -n 1 "$file")

    if [[ "$HEADER" != "id,name,amount" ]]
    then
        exit_failure "Invalid schema in $file"
    fi
done

log_info "Validation successful"