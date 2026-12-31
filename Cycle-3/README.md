
# Cycle 3 – Microsoft Fabric Data Engineering

## Project Overview
This project demonstrates an end-to-end data engineering pipeline using Microsoft Fabric, PySpark and Lakehouse architecture. The project implements the Medallion Architecture (Bronze, Silver and Gold) to ingest, clean, transform and organize Contoso retail data.

## Technologies Used
- Microsoft Fabric
- Fabric Lakehouse
- PySpark (Python)
- Data Factory Pipelines
- Delta Tables
- SQL
- Medallion Architecture

## Architecture

Contoso CSV Files → Bronze Layer → Silver Layer → Gold Layer → Analytics

## 1. Bronze Layer – Raw Data Ingestion
- Ingested Contoso retail CSV files into Microsoft Fabric Lakehouse.
- Created seven Bronze tables.
- Loaded FactOnlineSales and six dimension datasets.
- Verified successful ingestion and record counts.

## 2. Silver Layer – Data Transformation
- Used PySpark notebooks for data cleaning and transformation.
- Processed fact and dimension tables.
- Performed null-value and duplicate-key validation.
- Created seven Silver tables.

## 3. Gold Layer – Business-Ready Data
- Created six Gold dimension tables:
  - gold_dimproduct
  - gold_dimcustomer
  - gold_dimdate
  - gold_dimstore
  - gold_dimpromotion
  - gold_dimcurrency
- Created gold_factonlinesales.
- Verified row counts and key availability.

## 4. Pipeline Automation
- Created PL_Contoso_Bronze_Ingestion.
- Configured daily scheduling at 10:00 AM IST.
- Configured failure email notifications.
- Verified successful execution of all seven ingestion activities.

## Dataset
Contoso Retail Dataset:
- FactOnlineSales: 100,000 records
- DimProduct: 2,517 records
- DimCustomer: 18,869 records
- DimDate: 2,556 records
- DimStore: 306 records
- DimPromotion: 28 records
- DimCurrency: 28 records

## Project Outcome
Successfully implemented a Bronze-to-Silver-to-Gold data engineering workflow using Microsoft Fabric and PySpark, with automated ingestion scheduling and failure notifications.

## Author
Harshita Aggarwal

Microsoft Fabric Data Engineering Internship – CEI 2026
