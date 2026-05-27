#!/bin/bash

set -euo pipefail

source orchestration/utils.sh
source configs/db.conf

FILE="$ROOT_DIR/data/processed/processed_sales.csv"

mysql --local-infile=1 \
-u"$DB_USER" \
-p"$DB_PASSWORD" \
"$DB_NAME" <<EOF

LOAD DATA LOCAL INFILE '$FILE'
INTO TABLE sales
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(id,name,amount,tax,total);

EOF

log_info "Database load successful"