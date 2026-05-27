#!/bin/bash

set -euo pipefail

source orchestration/utils.sh

log_info "======================================="
log_info "PIPELINE STARTED"

bash orchestration/env_check.sh
bash orchestration/ingest.sh
bash orchestration/validate.sh
bash orchestration/transform.sh
bash orchestration/load.sh
bash orchestration/backup.sh
bash orchestration/cleanup.sh
bash orchestration/monitor.sh
bash orchestration/rotate_logs.sh

log_info "PIPELINE COMPLETED SUCCESSFULLY"
log_info "======================================="