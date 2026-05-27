# Bash-Centric Real Data Engineering Platform

# Overview

This project is a production-style mini Data Engineering Platform demonstrating how Bash orchestrates complete ETL/ELT workflows in real infrastructure environments.

The platform simulates real-world enterprise data pipelines used in companies such as:

* entity["company","Amazon","Technology company"]
* entity["company","Netflix","Streaming and technology company"]
* entity["company","Uber","Technology company"]
* entity["company","Airbnb","Technology company"]

The system handles:

* ingestion
* validation
* transformation
* loading
* monitoring
* logging
* backup
* cleanup
* orchestration
* scheduling

This project teaches how:

* Bash controls infrastructure workflows
* Python performs computation and transformation
* MySQL acts as a warehouse
* Linux automation works operationally
* ETL systems are debugged professionally

---

# TECH STACK

| Component | Purpose                      |
| --------- | ---------------------------- |
| Bash      | orchestration and automation |
| Python    | data transformation          |
| Pandas    | dataframe processing         |
| MySQL     | data warehouse               |
| Linux     | execution environment        |
| Cron      | scheduling                   |
| CSV       | source data                  |
| Logs      | observability                |

---

# FINAL PROJECT STRUCTURE

```text
Bash_Data_Platform/
│
├── orchestration/
│   ├── run_pipeline.sh
│   ├── ingest.sh
│   ├── validate.sh
│   ├── transform.sh
│   ├── load.sh
│   ├── backup.sh
│   ├── cleanup.sh
│   ├── monitor.sh
│   ├── rotate_logs.sh
│   ├── env_check.sh
│   ├── alert.sh
│   └── utils.sh
│
├── processing/
│   ├── transform.py
│   ├── requirements.txt
│   └── __init__.py
│
├── database/
│   └── schema.sql
│
├── configs/
│   └── db.conf
│
├── data/
│   ├── incoming/
│   ├── raw/
│   ├── processed/
│   ├── archive/
│   └── backups/
│
├── logs/
│   └── pipeline.log
│
├── sample_data/
│   └── sales.csv
│
├── venv/
│
└── README.md
```

---

# PIPELINE ARCHITECTURE

```text
CSV Source
   ↓
Bash Ingestion
   ↓
Validation Layer
   ↓
Python Transformation
   ↓
MySQL Warehouse
   ↓
Backup + Monitoring + Cleanup
   ↓
Logs + Alerts
```

---

# DATA FLOW EXPLANATION

# 1. INGESTION LAYER

File:

```text
orchestration/ingest.sh
```

Purpose:

* copies CSV files from source zone
* moves files into raw zone
* prepares files for processing

Engineering concept:

```text
landing zone → raw zone
```

---

# 2. VALIDATION LAYER

File:

```text
orchestration/validate.sh
```

Purpose:

* checks CSV schema
* checks empty files
* validates headers
* prevents corrupted ingestion

Engineering concept:

```text
data quality enforcement
```

---

# 3. TRANSFORMATION LAYER

File:

```text
processing/transform.py
```

Purpose:

* reads raw CSV
* creates tax column
* creates total column
* outputs processed dataset

Engineering concept:

```text
business logic transformation
```

---

# 4. LOADING LAYER

File:

```text
orchestration/load.sh
```

Purpose:

* bulk loads transformed data into MySQL
* uses LOAD DATA LOCAL INFILE
* performs warehouse ingestion

Engineering concept:

```text
warehouse bulk ingestion
```

---

# 5. BACKUP LAYER

File:

```text
orchestration/backup.sh
```

Purpose:

* creates database backups
* supports disaster recovery

Engineering concept:

```text
data durability
```

---

# 6. MONITORING LAYER

File:

```text
orchestration/monitor.sh
```

Purpose:

* monitors CPU
* monitors memory
* monitors disk usage
* records infrastructure health

Engineering concept:

```text
system observability
```

---

# 7. CLEANUP LAYER

File:

```text
orchestration/cleanup.sh
```

Purpose:

* archives processed raw files
* prevents storage buildup

Engineering concept:

```text
storage lifecycle management
```

---

# 8. ORCHESTRATION LAYER

File:

```text
orchestration/run_pipeline.sh
```

Purpose:

* controls full workflow execution
* coordinates ETL stages
* ensures execution order

Engineering concept:

```text
workflow orchestration
```

---

# IMPORTANT ENGINEERING PROBLEMS YOU SOLVED

## 1. CRLF VS LF ISSUE

Problem:

```text
Windows line endings corrupted shell execution
```

Fix:

```bash
dos2unix orchestration/*.sh
```

Concept learned:

```text
cross-platform shell compatibility
```

---

## 2. SHELL SCRIPT CORRUPTION

Problem:

```text
terminal output accidentally appended into scripts
```

Fix:

* recreated corrupted files
* isolated dependencies
* debugged utility sourcing

Concept learned:

```text
infrastructure debugging
```

---

## 3. PYTHON PACKAGE MANAGEMENT

Problem:

```text
externally-managed-environment
```

Fix:

```bash
python3 -m venv venv
source venv/bin/activate
```

Concept learned:

```text
virtual environment isolation
```

---

## 4. MYSQL AUTHENTICATION

Problem:

```text
root authentication failed
```

Fix:

* created dedicated warehouse user
* configured least privilege access

Concept learned:

```text
service account architecture
```

---

## 5. LOCAL INFILE SECURITY

Problem:

```text
Loading local data is disabled
```

Fix:

```sql
SET GLOBAL local_infile = 1;
```

Concept learned:

```text
bulk warehouse ingestion security
```

---

# WHERE TO EXECUTE COMMANDS

You use TWO environments:

| Environment | Used For                |
| ----------- | ----------------------- |
| PowerShell  | Windows file operations |
| WSL Ubuntu  | Linux execution         |

Most pipeline commands should be executed in:

# WSL Ubuntu Terminal

---

# PROJECT EXECUTION LOCATION

Navigate to project root:

```bash
cd "/mnt/c/Users/ANIRBAN MONDAL/Desktop/Bash_Data_Platform"
```

Execute ALL Bash pipeline commands from here.

---

# COMPLETE EXECUTION GUIDE

# STEP 1 — OPEN WSL

Open Ubuntu WSL terminal.

---

# STEP 2 — GO TO PROJECT

```bash
cd "/mnt/c/Users/ANIRBAN MONDAL/Desktop/Bash_Data_Platform"
```

---

# STEP 3 — ACTIVATE PYTHON ENVIRONMENT

```bash
source venv/bin/activate
```

Expected:

```text
(venv)
```

appears in terminal.

---

# STEP 4 — VERIFY PYTHON DEPENDENCIES

```bash
python3 -c "import pandas; print(pandas.__version__)"
```

---

# STEP 5 — START MYSQL SERVICE

```bash
sudo service mysql start
```

---

# STEP 6 — TEST INGESTION

```bash
bash orchestration/ingest.sh
```

Expected:

```text
[INFO] Ingestion completed successfully
```

---

# STEP 7 — TEST VALIDATION

```bash
bash orchestration/validate.sh
```

Expected:

```text
[INFO] Validation successful
```

---

# STEP 8 — TEST TRANSFORMATION

```bash
bash orchestration/transform.sh
```

Expected:

```text
Transformation completed successfully
```

---

# STEP 9 — VERIFY TRANSFORMED OUTPUT

```bash
cat data/processed/processed_sales.csv
```

Expected:

```csv
id,name,amount,tax,total
1,John,500,90.0,590.0
2,Alice,700,126.0,826.0
3,Bob,300,54.0,354.0
4,Eve,900,162.0,1062.0
```

---

# STEP 10 — ENABLE MYSQL LOCAL INFILE

Open MySQL:

```bash
sudo mysql
```

Inside MySQL:

```sql
SET GLOBAL local_infile = 1;
```

Exit:

```sql
exit;
```

---

# STEP 11 — CREATE DATABASE

```bash
sudo mysql
```

Inside MySQL:

```sql
CREATE DATABASE datawarehouse;
exit;
```

---

# STEP 12 — CREATE TABLES

```bash
mysql -u dw_user -p datawarehouse < database/schema.sql
```

---

# STEP 13 — TEST LOAD STAGE

```bash
bash orchestration/load.sh
```

Expected:

```text
[INFO] Database load successful
```

---

# STEP 14 — VERIFY MYSQL DATA

```bash
mysql -u dw_user -p
```

Then:

```sql
USE datawarehouse;
SELECT * FROM sales;
```

---

# STEP 15 — RUN FULL PIPELINE

```bash
bash orchestration/run_pipeline.sh
```

---

# STEP 16 — CHECK LOGS

```bash
cat logs/pipeline.log
```

---

# STEP 17 — CHECK DATABASE BACKUPS

```bash
ls data/backups
```

---

# STEP 18 — AUTOMATE WITH CRON

Open cron:

```bash
crontab -e
```

Run every hour:

```bash
0 * * * * /full/path/Bash_Data_Platform/orchestration/run_pipeline.sh
```

---

# IMPORTANT FILES EXPLAINED

| File            | Purpose                   |
| --------------- | ------------------------- |
| ingest.sh       | copies source data        |
| validate.sh     | validates raw data        |
| transform.py    | business transformation   |
| load.sh         | loads into warehouse      |
| backup.sh       | backup automation         |
| monitor.sh      | infrastructure monitoring |
| cleanup.sh      | archive management        |
| utils.sh        | shared logging utilities  |
| run_pipeline.sh | master orchestrator       |
| db.conf         | database configuration    |
| schema.sql      | warehouse schema          |

---

# LOGGING SYSTEM

Logs stored in:

```text
logs/pipeline.log
```

Tracks:

* pipeline start
* success events
* failures
* transformations
* loading events
* monitoring events

Engineering concept:

```text
observability
```

---

# REAL INDUSTRY MAPPING

| Your Project       | Enterprise Equivalent |
| ------------------ | --------------------- |
| Bash orchestration | Airflow / Prefect     |
| CSV ingestion      | Kafka / S3 ingestion  |
| Pandas             | Spark                 |
| MySQL              | Snowflake / BigQuery  |
| Cron               | Enterprise scheduler  |
| Logs               | Datadog / ELK         |
| Monitoring         | Prometheus / Grafana  |

---

# SKILLS YOU LEARNED

## Linux Skills

* shell scripting
* file permissions
* cron scheduling
* process execution
* environment debugging
* package management

---

## Data Engineering Skills

* ETL pipelines
* orchestration
* warehouse loading
* validation frameworks
* logging systems
* monitoring systems
* bulk ingestion
* operational debugging

---

## Infrastructure Skills

* dependency isolation
* MySQL administration
* service accounts
* backup architecture
* environment configuration
* observability

---

# PROFESSIONAL UPGRADE PATH

| Beginner          | Advanced            |
| ----------------- | ------------------- |
| Bash              | Apache Airflow      |
| CSV               | Kafka Streams       |
| Pandas            | Apache Spark        |
| MySQL             | Snowflake           |
| Cron              | Kubernetes CronJobs |
| Local Storage     | AWS S3              |
| Local Monitoring  | Prometheus          |
| Manual Deployment | CI/CD Pipelines     |

---

# FINAL LESSON

This project demonstrates the fundamental architecture behind real data platforms.

The tools may change at enterprise scale, but the core engineering concepts remain identical:

```text
ingest → validate → transform → load → monitor → automate
```

A real Data Engineer must understand:

* infrastructure orchestration
* operational debugging
* data quality enforcement
* warehouse loading
* automation systems
* reliability engineering

This project gives foundational exposure to all of them.
