#!/bin/bash

set -euo pipefail

source orchestration/utils.sh

DEPENDENCIES=("python3" "mysql" "mysqldump")

for dep in "${DEPENDENCIES[@]}"
do
    if ! command -v "$dep" &> /dev/null
    then
        exit_failure "$dep is not installed"
    fi
done

log_info "Environment validation successful"