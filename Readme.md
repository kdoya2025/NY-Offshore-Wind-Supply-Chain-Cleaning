NYSERDA Offshore Wind Supply Chain: Data Engineering & Optimization Case Study
📈 Project Overview
This project focuses on transforming a raw, high-noise dataset from NYSERDA into a high-integrity, actionable database of offshore wind suppliers. By applying advanced SQL cleaning techniques and business-driven filtering, I reduced the dataset from ~2,200 records to 1,301 verified, contactable leads, ready for procurement and logistics analysis.
Opens in a new window
Shutterstock

🛠 Tech Stack
Language: MySQL (SQL8.0)

Techniques: Window Functions (Deduplication), Data Profiling, Schema Optimization, DML/DDL.

Environment: MySQL Workbench / Command Line.

🏗 Data Engineering Workflow
1. Staging & Architecture
To ensure data safety, I implemented a Staging Table Strategy. I created supply_chain_dataset2 as a dedicated cleaning environment, preserving the raw source data in the primary table. I also optimized the schema by dropping low-fill columns like Phone_1 and Street Address 2 to focus on high-density data.

2. Multi-Factor Deduplication
Standard DISTINCT commands were insufficient for this dataset. I utilized a Window Function (ROW_NUMBER) to partition records by multiple identity markers:

Organization Name

Website

Email

Country

This ensured that the deduplication process accounted for slight variations in entry while keeping the most complete record.

3. Geographic & Categorical Hygiene
Data integrity was improved by manual and automated standardization:

Typo Correction: Corrected entries like "Brooklym" to "Brooklyn" and "Ny" to "New York".

Standardization: Normalized country codes to "USA" and unified varied "Null" indicators (e.g., n/a, none, no website) into a single "Not Provided" category.

4. Business Logic: The "Contactability" Filter
A major value-add in this project was the application of a Contactability Filter. I proactively removed rows where both the Email and Contact First Name were missing.

Rationale: In a professional supply chain directory, a record without a point of contact is unactionable and degrades the quality of the database for the end-user.

📊 Key Results & Insights
Data Reduction: Successfully removed ~41% of "noise" (duplicates and uncontactable leads).

High-Value Hubs: Identified geographic clusters in NYC and Albany, providing insights for regional logistics planning.

Certification Tracking: Standardized the MWBE Certification field, allowing for instant reporting on diversity and inclusion metrics within the New York energy sector.


Repository Structure
Raw_Data/: Original NYSERDA CSV.

Scripts/: SQL cleaning script containing DDL/DML logic.

Cleaned_Data/: Final CSV deliverable (Final_Cleaned_Supply_Chain_Dataset.csv).

Documentation/: This README and project overview.