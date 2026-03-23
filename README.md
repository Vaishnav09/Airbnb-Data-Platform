# 🏡 Airbnb Data Platform  
**Production-Style ELT Pipeline | Snowflake · dbt · Dimensional Modeling**

---

## 📌 Project Overview

Architected and implemented a scalable Airbnb data platform to transform raw datasets into reliable, analytics-ready data models supporting business reporting and decision-making.

This project replicates a real-world analytics engineering environment, focusing on building **trusted data pipelines, consistent metrics, and scalable data models** for downstream analytics.

---


## 🏗️ Architecture


<img width="1988" height="882" alt="360083ED-74C2-49FA-B8D5-DA47FE4D919C" src="https://github.com/user-attachments/assets/7516a061-f52f-437a-a478-5a763032b7ca" />

### 🔄 Data Flow

- **Ingestion → Bronze (Snowflake)**  
  Ingested raw Airbnb datasets into Snowflake with minimal transformation to preserve source fidelity and enable reprocessing.

- **Transformation → Silver (dbt)**  
  Developed modular dbt models to clean, standardize, and integrate data, ensuring consistency across sources.

- **Modeling → Gold Layer**  
  Designed curated datasets aligned with analytical use cases such as revenue tracking and listing performance.

- **Serving → Star Schema (SCD Type 2)**  
  Delivered fact and dimension tables with historical tracking to support accurate point-in-time reporting.

---

## ⚙️ What I Built

### 🔹 Scalable ELT Pipeline
- Designed a layered Bronze → Silver → Gold architecture using Snowflake and dbt  
- Separated ingestion, transformation, and business logic to improve maintainability and scalability  
- Built pipelines to support repeatable and reliable data processing workflows  

---

### 🔹 Modular Transformation Framework (dbt)
- Developed structured dbt models across:
  - `staging` (data cleaning and normalization)  
  - `intermediate` (business transformations and joins)  
  - `marts` (analytics-ready outputs)  
- Used Jinja templating to standardize transformations and reduce duplication  
- Implemented incremental models to process only new and updated records  

---

### 🔹 Data Modeling for Analytics
- Designed a star schema optimized for analytical queries and BI tools  
- Modeled fact and dimension tables to support:
  - Revenue and booking analysis  
  - Listing and host performance tracking  
  - Trend and seasonality insights  

---

### 🔹 Historical Tracking (SCD Type 2)
- Implemented SCD Type 2 logic to maintain historical versions of dimension records  
- Enabled accurate time-based reporting and change tracking  

---

### 🔹 Data Quality & Reliability
- Implemented dbt tests (uniqueness, not null, relationships) to validate data integrity  
- Ensured consistency across transformation layers  
- Designed pipelines with a focus on **data trust and reproducibility**, aligning with production standards  

---

### 🔹 Performance & Cost Optimization
- Built incremental pipelines to reduce data processing overhead  
- Optimized Snowflake compute usage by limiting full refresh operations  
- Designed transformations to scale with increasing data volume  

---

## 🛠️ Tech Stack

| Category            | Tools |
|--------------------|------|
| Data Warehouse     | Snowflake |
| Transformation     | dbt (SQL, Jinja) |
| Data Modeling      | Star Schema |
| Storage            | AWS S3 |
| Version Control    | Git, GitHub |

---

## 📈 Business Value

- Transformed raw Airbnb data into **trusted, analytics-ready datasets**  
- Established a consistent foundation for **business metrics and reporting**  
- Enabled analytical use cases including:
  - Revenue and booking trend analysis  
  - Listing performance monitoring  
  - Historical reporting using SCD Type 2  
- Improved data reliability through automated validation checks  
- Built a scalable foundation for downstream BI and analytics workflows  

---

## 📊 Scale & Complexity

- Developed multiple dbt models across staging, intermediate, and mart layers  
- Designed modular pipelines to support extensibility and future data sources  
- Structured transformations to be reusable, maintainable, and production-aligned  

---

## 📂 Project Structure

models/
├── staging/  
├── intermediate/  
├── marts/  

---

## 🔮 Next Steps

- Integrate BI dashboards (Power BI / Tableau)  
- Add CI/CD pipelines for automated dbt deployments  
- Implement orchestration (Airflow)  
- Expand to support real-time data ingestion  
