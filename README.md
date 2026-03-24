# SQL Data Cleaning Project

## Project Overview

This project demonstrates how SQL can be used to clean and prepare raw
data for analysis. Real-world datasets often contain missing values,
duplicate records, inconsistent formatting, and incorrect data types.
The goal of this project is to identify these issues and clean the data
using SQL queries.

The cleaned dataset can then be used for data analysis, visualization,
or machine learning applications.

## Dataset

The dataset used in this project contains raw records that require
cleaning before analysis. Common data quality issues include:

-   Duplicate records
-   Missing values
-   Inconsistent data formatting
-   Unstructured text fields
-   Incorrect data types

## Data Cleaning Steps

1.  Inspecting the dataset and reviewing table structure
2.  Removing duplicate records
3.  Handling missing values
4.  Standardizing data formats such as dates
5.  Splitting and transforming columns
6.  Validating the cleaned data

## Technologies Used

-   SQL
-   Azure Data Studio
-   SQL Server / MySQL / PostgreSQL
-   Data Cleaning Techniques

## Example SQL Queries

### Remove Duplicate Records

``` sql
WITH DuplicateCTE AS (
SELECT *, ROW_NUMBER() OVER(PARTITION BY column_name ORDER BY id) AS row_num
FROM dataset
)
DELETE FROM DuplicateCTE
WHERE row_num > 1;
```

### Standardize Date Format

``` sql
UPDATE dataset
SET sale_date = CONVERT(date, sale_date);
```

### Check Missing Values

``` sql
SELECT *
FROM dataset
WHERE column_name IS NULL;
```

## Key Skills Demonstrated

-   SQL Data Cleaning
-   Data Transformation
-   Handling Missing Data
-   Removing Duplicates
-   Data Quality Improvement
-   Preparing Data for Analysis

## Author

This project is part of a data analytics portfolio demonstrating
practical SQL skills for working with real-world datasets.
