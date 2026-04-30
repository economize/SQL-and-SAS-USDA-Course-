# USDA ERS Data Systems: SQL & SAS Training Curriculum

## Overview
This repository contains a comprehensive SQL and SAS training curriculum developed for PhD and Master-level interns at the USDA Economic Research Service (ERS). 

Federal agricultural and economic databases are highly complex, often containing hundreds of millions of rows, esoteric naming conventions, and highly specific variable groupings (e.g., distinguishing between physical quantity, price, and cash receipt valuations). This curriculum was designed to bridge the gap between academic theory and production-level database querying, rapidly onboarding junior economists to navigate and manipulate massive relational databases safely and efficiently.

## Curriculum Structure
The lesson plan progresses from basic data retrieval to advanced programmatic SQL administration:
* **Lesson 1-2: Foundations:** Basic querying, character/numeric data transformations, and concatenation logic for harmonizing variable names.
* **Lesson 3: Conditional Logic:** Implementing `CASE` statements and complex `WHERE` clause logic to subset multi-condition economic indicators (e.g., isolating specific regional crop cash receipts).
* **Lesson 4-5: Relational Joins & Aggregation:** Inner/Outer joining primary data tables with descriptive lookup schema. Utilizing `GROUP BY` and `HAVING` clauses to generate state and national-level aggregate metrics.
* **Lesson 6: Sub-queries & Set Logic:** Implementing inline views, nested queries for percentage-of-total calculations, and set operations (`UNION`, `INTERSECT`).
* **Lesson 9: DDL & DML Operations:** Safely creating sandbox tables, altering schemas, and performing `INSERT`, `UPDATE`, and `DELETE` operations without compromising production data integrity.
* **Stored Procedures:** Designing parameterized stored procedures to automate repetitive variable lookups and data retrieval tasks.

## Technical Environment
* **Languages:** T-SQL (Microsoft SQL Server), SAS Proc SQL
* **Data Context:** The queries in this curriculum interact with sanitized, structural replicas of core federal databases, including the NASS QuickStats database and the ERS Farm Income and Wealth Statistics database.

*Note: All proprietary server paths, internal schema references, and PII have been anonymized in this public repository to comply with federal data security standards. Bracketed terms (e.g., `[USDA_Farm_Income_DB]`) represent structural placeholders.*