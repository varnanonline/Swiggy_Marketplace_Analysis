# Swiggy Marketplace Analytics

End-to-end SQL + Power BI analytics project exploring Swiggy marketplace data across Indian cities and restaurant chains.

## Project Summary

This project was built to take a raw CSV dataset, clean and validate it in MySQL, explore the data with SQL, and then turn the results into a Power BI dashboard.

The main goal was not just to build charts, but to understand the data deeply enough to ask the right questions, identify meaningful patterns, and avoid making unsupported assumptions about the dataset grain.

## Why I Built This Project

I wanted a project that would demonstrate more than basic SQL syntax.

This project helped me practice:

- data cleaning and staging in MySQL
- exploratory analysis with aggregations, CTEs, and window functions
- translating SQL outputs into business insights
- building a clean dashboard in Power BI
- handling ambiguity in real-world datasets

## Tools Used

- MySQL
- MySQL Workbench
- Power BI
- SQL
- CTEs
- Window Functions
- DAX
- GitHub

## Dataset Notes

The dataset contains food marketplace records across Indian cities and restaurants, with columns such as:

- State
- City
- Order Date
- Restaurant
- Location
- Category
- Dish Name
- Price (INR)
- Rating
- Rating Count

A key part of the project was understanding what one row actually represented before drawing conclusions. Since the dataset did not contain transaction-level fields such as order ID, customer ID, or quantity, I treated it as a marketplace-style observational dataset and focused on metrics that were directly supported by the data.

## My Approach

### 1) Loading and staging the data
I first converted the raw .xlsx file into a .CSV file and loaded it into MySQL Workbench, then created a staging table to work safely without touching the original load.

### 2) Cleaning and type conversion
I standardized the data types so analysis would be reliable:
- converted date strings into proper dates
- converted price values into numeric form
- checked naming inconsistencies in dish names
- investigated possible duplicates before removing anything

### 3) Duplicate validation
I used window functions to inspect repeated rows, but rather than deleting records blindly, I verified whether the repeated-looking entries were actually repeated observations from the same restaurant and city rather than true duplicates.

That step was important because the wrong deletion strategy can destroy valid business data.

### 4) Exploratory analysis
I then explored the dataset from multiple angles:
- city-wise order frequency
- city-wise restaurant concentration
- city-wise revenue proxy
- overall revenue proxy
- top restaurant by city
- top restaurant by revenue
- monthly performance trends

### 5) Power BI dashboarding
Finally, I connected the SQL outputs to Power BI and created a dashboard with:
- KPI cards
- city-wise charts
- restaurant performance views
- monthly trend analysis
- a branded Swiggy-style visual theme

## Challenges I Faced and How I Solved Them

### Import and database performance issues
The CSV import and some SQL operations were slow at first because the dataset was large and the import workflow was not optimized for repeated GUI-based attempts.

**What I did**
- created a staging table
- adjusted MySQL temporary table settings
- moved from trial-and-error GUI import attempts to a direct SQL-driven workflow
- validated row counts after every important step

**What I learned**
Large analytical datasets are often more about workflow discipline than raw syntax.

### Duplicate detection was not straightforward
At first, several rows looked duplicated. But after investigation, I realized that repeated restaurant/city/date patterns did not automatically mean bad data.

**What I did**
- used `ROW_NUMBER()` and CTEs to inspect repeated combinations
- manually checked suspicious rows
- avoided deleting records unless I could prove they were true duplicates

**What I learned**
A record that looks like a duplicate is not always a duplicate. Data context matters.

### Interpreting the dataset grain
One of the biggest analytical decisions was deciding whether this dataset should be treated as transaction-level order data or as a broader marketplace observation dataset.

**What I did**
- inspected column structure
- checked the presence of missing transaction fields
- tested row patterns across dates and cities
- narrowed the analysis to what the data could actually support

**What I learned**
Before writing conclusions, the analyst must understand what a row means.

### Power BI visualization issues
I also had to deal with layout, sorting, and formatting issues in Power BI.

**What I did**
- built KPI cards
- sorted month names correctly
- applied a Swiggy-themed palette
- formatted visuals for readability
- exported the final dashboard to PDF

**What I learned**
Dashboard design is not just about charts. It is about clarity, hierarchy, and visual storytelling.

## Key Insights

- The dataset covers 28 cities and spans January to August 2025.
- Bengaluru emerged as the strongest city in the analysis.
- KFC and McDonald’s appeared repeatedly among the strongest restaurant brands.
- Large restaurant chains dominate a meaningful share of the observed marketplace activity.
- Monthly trends show how activity changes over time across the recorded period.

## Dashboard Highlights

The final dashboard includes:
- total sales
- total orders
- highest-performing city
- top-selling restaurant
- orders by city
- sales by city
- sales by restaurant
- monthly sales trend

## What This Project Helped Me Learn

This project strengthened my ability to:
- work with large datasets in SQL
- use CTEs and window functions in practical analysis
- validate assumptions before drawing conclusions
- convert SQL outputs into business-friendly visuals
- present findings in a clean portfolio-ready format

## Future Improvements

If I continue improving this project, I would like to:
- add more slicers and interactivity in Power BI
- replace weaker visuals with more comparison-friendly charts
- add an insight summary section
- create a second project with a different business problem for a stronger portfolio

## Repository Structure

```text
Swiggy-Marketplace-Analytics/
├── sql/
│   ├── Cleaning.sql
│   ├── Exploration.sql
│   └── sql_to_powerbi.sql
├── dashboard/
│   └── swiggy_visuals.pdf
├── README.md
└── screenshots/
```

## Note

The database connection setup file in this project was useful during local development, but it should be sanitized before public sharing if it contains any machine-specific credentials.
