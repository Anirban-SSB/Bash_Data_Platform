#!/bin/bash

set -euo pipefail

source orchestration/utils.sh

find "$ROOT_DIR/logs" -name "*.log" -mtime +7 -delete

log_info "Old logs rotated"