# Hospital Data Analysis with SQL Server

## Project Overview

Project Vicky is a hospital data analysis project developed using Microsoft SQL Server to explore hospital operations, patient encounters, healthcare costs, insurance coverage, and patient behaviour.

The project focuses on transforming raw hospital records into meaningful insights by answering business questions that could help hospital management understand patient trends, evaluate financial performance, monitor healthcare utilisation, and make more informed operational decisions.

Rather than simply querying data, the goal is to use SQL to investigate real-world healthcare questions and identify patterns that matter to hospital operations.

## Business Objectives

The analysis is organised around three major areas:

### 1. Encounter Analysis
- Determine the total number of hospital encounters recorded each year.
- Analyse the yearly distribution of encounters across different encounter classes.
- Compare the percentage of encounters lasting over 24 hours against those lasting under 24 hours.

### 2. Cost and Coverage Insights
- Identify encounters with zero payer coverage and calculate their percentage of total encounters.
- Identify the most frequently performed procedures and examine their average base costs.
- Investigate procedures with the highest average base costs.
- Analyse the average total claim cost across different payers.

### 3. Patient Behaviour Analysis
- Examine the number of unique patients admitted across quarters over time.
- Identify patients who experienced another encounter within 30 days of a previous encounter.
- Identify patients with the highest number of readmissions within the defined 30-day period.

## Dataset Overview

The project uses a hospital dataset containing four major tables:

| Table | Number of Records |
|---|---:|
| Payers | 10 |
| Patients | 973 |
| Procedures | 47,701 |
| Encounters | 27,891 |
| **Total** | **76,575** |

### Database Tables

- **Patients:** Contains patient-related information.
- **Encounters:** Contains records of hospital visits, encounter classes, dates, payer coverage and claim costs.
- **Procedures:** Contains medical procedures performed and their associated costs.
- **Payers:** Contains information about healthcare insurance payers.

## Tools and Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Structured Query Language (SQL)

## SQL Concepts Applied

The project involves several SQL concepts and analytical techniques, including:

- SELECT statements and filtering
- Aggregate functions: `COUNT()`, `SUM()` and `AVG()`
- Data grouping using `GROUP BY`
- Conditional logic using `CASE WHEN`
- Common Table Expressions (CTEs)
- Date and time functions: `YEAR()`, `DATEPART()` and `DATEDIFF()`
- Window functions using `OVER()` and `PARTITION BY`
- Ranking and sorting
- `LAG()` for analysing previous patient encounters
- Percentage calculations
- `COUNT(DISTINCT)` for unique patient analysis
- Joins and relational database analysis

## Analytical Approach

The analysis follows a structured process:

1. Understand the database structure and the relationships between tables.
2. Identify relevant columns for each business question.
3. Write SQL queries to extract and aggregate the required information.
4. Apply date functions and window functions to investigate time-based patterns.
5. Calculate percentages, averages and counts to support comparisons.
6. Interpret query results in relation to the hospital's operational and financial needs.

## Expected Business Value

The analysis is intended to help hospital management:

- Understand changes in patient encounter volumes over time.
- Identify patterns in hospital utilisation and patient visits.
- Examine the distribution of healthcare costs.
- Understand the extent of insurance payer coverage.
- Identify recurring patient encounters and readmission patterns.
- Support better resource planning and operational decisions.

## Project Learning Outcomes

Through this project, I strengthened my ability to use SQL for practical data analysis, particularly in working with relational databases, writing multi-stage queries, applying window functions, analysing patient behaviour and translating business questions into SQL solutions.

One of the key learning experiences was understanding how to use CTEs and window functions such as `LAG()` and `PARTITION BY` to investigate patient encounter histories and time-based patterns.

## Conclusion

The Hospital data analysis demonstrates the application of SQL Server in healthcare data analysis. It explores how structured hospital records can be used to answer operational, financial and patient-related questions.

The project also reflects my continuous development in SQL and my interest in using data analysis to solve practical business problems.

---

**Project:** Hospital Data Analysis  
**Database:** Hospital Database  
**Technology:** Microsoft SQL Server  
**Focus:** Healthcare Analytics | SQL | Business Intelligence
