
# Cycle 3 – Microsoft Fabric Data Engineering

**Program:** Celebal Technologies CEI 2026  
**Author:** Harshita Aggarwal

## Project Overview
Implemented a Contoso Retail data engineering project using Microsoft Fabric and the Medallion Architecture (Bronze → Silver → Gold).

## Technologies Used
- Microsoft Fabric, OneLake and Lakehouse
- Data Factory Pipelines
- PySpark and Delta Lake
- Fabric Warehouse and T-SQL

## Implementation

**Bronze Layer:** Ingested seven Contoso CSV datasets using Data Factory.

**Silver Layer:** Cleaned, standardized and validated data using PySpark notebooks.

**Gold Layer:** Created seven fact and dimension tables in Fabric Warehouse using T-SQL.

## Dataset Summary

| Layer | Tables | Records |
|---|---:|---:|
| Bronze | 7 | 100,000 fact rows |
| Silver | 7 | 100,000 fact rows |
| Gold Warehouse | 7 | 100,000 fact rows |

The six dimension tables contain 24,304 records in total.

## Pipeline and Scheduling
- Pipeline: `PL_Contoso_Bronze_Ingestion`
- Daily schedule: 10:00 AM IST
- Failure notifications: Configured
- Seven Bronze Copy activities: Successfully executed.

**Execution limitation:** The integrated Notebook activity encountered Fabric Spark capacity error HTTP 430 (`TooManyRequestsForCapacity`). The tables were created and verified separately, but successful automated end-to-end execution remains pending.

## Deliverables
- PySpark transformation notebook
- Gold Warehouse SQL queries
- Verified fact and dimension tables
- Architecture diagram
- Project report and execution screenshots

## Conclusion
The Bronze, Silver and Gold layers were implemented using Microsoft Fabric. Warehouse tables and row counts were verified. The remaining pipeline automation limitation is documented transparently.

**Project:** Cycle 3 – Microsoft Fabric Data Engineering
