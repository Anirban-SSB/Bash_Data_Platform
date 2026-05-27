#!/bin/bash

set -euo pipefail

source orchestration/utils.sh

PYTHON="$ROOT_DIR/venv/bin/python"

"$PYTHON" processing/transform.py

log_info "Transformation step successful"
