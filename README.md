# SwiggyScope – Restaurant Market & Delivery Performance Analysis

A data analytics portfolio project exploring restaurant listings, pricing, customer ratings, cuisine categories, and estimated delivery times across 9 Indian cities.

## Project Overview

SwiggyScope analyses approximately 8,680 restaurant listings to understand restaurant distribution, listed price patterns, customer rating trends, cuisine variety, and estimated delivery performance.

The project uses Python for data cleaning and exploratory analysis, MySQL for querying and analysis, and Power BI for interactive dashboard development.

## Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **SQL:** MySQL, MySQL Workbench
- **Business Intelligence:** Microsoft Power BI
- **Environment:** Jupyter Notebook

## Project Workflow

1. **Data Inspection:** Examined the dataset structure, columns, data types, and missing values.
2. **Data Cleaning:** Prepared the dataset for analysis using Python.
3. **Exploratory Data Analysis:** Investigated pricing, ratings, cuisines, restaurant distribution, and delivery times.
4. **SQL Analysis:** Used MySQL queries, aggregations, grouping, and ranking to identify patterns.
5. **Dashboard Development:** Built an interactive Power BI dashboard with KPI cards, charts, and slicers.

## Key Findings

- **8,680** restaurant listings are included in the dataset.
- Kolkata has the highest number of listings, with **1,346 restaurants**.
- Chennai has the highest average restaurant rating at approximately **3.78**.
- Mumbai has the highest average listed price at approximately **₹393.79**.
- Ahmedabad has the shortest average estimated delivery time at approximately **44.71 minutes**.
- Indian is the most frequent exact food-type label, with **389 listings**.

## Power BI Dashboard

The interactive dashboard presents restaurant distribution, average ratings, listed prices, estimated delivery times, and food-type comparisons across cities.

![SwiggyScope Dashboard](screenshots/SwiggyScope%20Dashboard%20screenshot.png)

[View Dashboard PDF](dashboard/SwiggyScope.pdf)

## Repository Structure

```text
SwiggyScope/
│
├── data/
│   └── swiggy_cleaned.csv
│
├── notebooks/
│   ├── 01_Data_Inspection.ipynb
│   └── 02_Exploratory_Data_Analysis.ipynb
│
├── dashboard/
│   ├── SwiggyScope.pbix
│   └── SwiggyScope.pdf
│
├── screenshots/
│   └── SwiggyScope Dashboard Screenshot.png
│
├── docs/
│   └── SQL_Analysis.sql
│
└── README.md
```

## Dataset

The project uses restaurant listing data containing city, area, restaurant name, listed price, average rating, total ratings, food type, address, and estimated delivery time.

**Dataset source:** [Swiggy Restaurant Data Analysis – GitHub](https://github.com/prashanthakur004/Swiggy-Restaurant-Data-Analysis)

## Important Note

This dataset contains restaurant listing information, not individual food orders or transaction records. Therefore, this project focuses on restaurant market patterns and listing-level indicators rather than actual sales, revenue, or order performance.

## Author

**Payal Shakyawar**

BCA Graduate | Aspiring Data Analyst

[GitHub Profile](https://github.com/payal-0011)
