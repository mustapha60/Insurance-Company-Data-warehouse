# Insurance-Company-Data-warehouse
![image alt](https://github.com/mustapha60/Insurance-Company-Data-warehouse/blob/main/WhatsApp%20Image%202026-11-27%20at%2016.27.25.jpeg?raw=true)

Insurance Data Engineering Project

📖 Overview

This project demonstrates the design and implementation of a modern insurance data platform that transforms raw insurance data into analytics-ready datasets. The solution integrates policy, customer, claims, and agent data through automated ETL pipelines and stores them in a dimensional data warehouse to support reporting, risk analysis, and business intelligence.

The project showcases key data engineering concepts including data ingestion, data modelling, data transformation, data quality validation, and analytics enablement.

🎯 Business Problem

Insurance companies collect data from multiple operational systems, making it challenging to obtain a unified view of customers, policies, claims, and business performance.

This project addresses these challenges by:

Consolidating insurance data from multiple sources
Improving data quality and consistency
Creating a single source of truth
Enabling faster reporting and analytics
Supporting data-driven decision-making

🏗️ Architecture

Source Systems
│
├── Customers
├── Policies
├── Claims
├── Agents
└── Payments


▼
Data Ingestion
│
▼
Data Transformation
│
▼
Data Warehouse
│
├── DimCustomer
├── DimPolicy
├── DimAgent
├── DimDate
└── FactClaims
│
▼
Analytics Layer
📊 Data Model

The warehouse follows a Star Schema design:

Dimension Tables
Table	Description
DimCustomer	Customer information
DimPolicy	Policy details
DimAgent	Insurance agent details
DimDate	Calendar and reporting dates
Fact Tables
Table	Description
FactClaims	Claims transactions and metrics
FactPremiums	Premium payment information

⚙️ Technologies Used

SQL,
DuckDB / MotherDuck,
Git & GitHub,
Data Warehouse Modelling,
ETL/ELT Pipelines.

🔄 ETL Process

Extract
Load raw insurance datasets from source systems.
Transform
Clean and standardise data.
Remove duplicates.
Handle missing values.
Generate surrogate keys.
Apply business rules.
Load
Populate dimension tables.
Load fact tables.
Validate data quality.

📈 Key Insights Enabled

The platform enables analysis of:

Claims frequency trends
Claim settlement performance
Premium revenue analysis
Customer retention metrics
Agent performance analysis
Policy growth trends
✅ Data Quality Checks

Implemented quality controls including:

Null value validation
Duplicate detection
Referential integrity checks
Data type validation
Business rule validation.

🚀 Project Outcomes

Built a scalable insurance data warehouse
Implemented automated ETL workflows
Improved data consistency and reliability
Delivered analytics-ready datasets
Enabled business reporting and KPI tracking.
