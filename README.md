# End-to-End Incremental Data Pipeline (Hadoop & Hive)

## 1. Executive Summary
This project implements a scalable Extract, Transform, Load (ETL) pipeline designed to process incremental data loads efficiently. The solution leverages **Google Cloud Dataproc (Hadoop/Hive)** to handle large-scale datasets, focusing on data integrity, automated process controls, and storage optimization.

**Business Logic:**
The system ensures that new transactional data is ingested daily without duplicating existing records, providing accurate data availability for downstream business analytics.

## 2. System Architecture & Controls
The pipeline is designed with specific **IT Controls** to ensure reliability and auditability:

### A. Storage Optimization (Bucketing & Partitioning)
* **Control Implemented:** Hive tables are partitioned by `date` and bucketed by `customer_id`.
* **Audit & Risk Benefit:**
    * **Performance:** Reduces query latency by preventing full-table scans (Cost/Efficiency Risk).
    * **Organization:** logically separates historical data, making archival and retrieval auditable.

### B. Automated Scheduling (Cron)
* **Control Implemented:** The ETL shell scripts are scheduled via Linux `cron` jobs.
* **Audit & Risk Benefit:**
    * **Timeliness:** Ensures data is available at the start of every business day (Availability Risk).
    * **Consistency:** Removes human error associated with manual execution.

### C. Data Integrity Checks
* **Control Implemented:** Incremental load logic ensures only *new* data is processed.
* **Audit & Risk Benefit:** Prevents data duplication and maintains the "Completeness and Accuracy" (C&A) of the reporting dataset.

## 3. Technology Stack
* **Infrastructure:** Google Cloud Platform (Dataproc)
* **Storage:** HDFS (Hadoop Distributed File System)
* **Warehousing:** Apache Hive
* **Orchestration:** Linux Shell Scripting & Cron

## 4. Repository Structure
* `/scripts/cron.sh` - Main executable for the pipeline.
* `/scripts/hive_delta.hql` - DDL and DML scripts for Hive optimization.
* `/logs/` - Execution logs for audit trails (simulated).

## 5. Setup & Execution
1.  **Prerequisite:** Google Cloud Dataproc Cluster (Hadoop 3.x, Hive 3.x).
2.  **Deployment:**
    ```bash
    git clone [https://github.com/Athithyaraagul/Hadoop-Incremental-Pipeline.git](https://github.com/Athithyaraagul/Hadoop-Incremental-Pipeline.git)
    cd Hadoop-Incremental-Pipeline
    sh scripts/cron.sh
    ```