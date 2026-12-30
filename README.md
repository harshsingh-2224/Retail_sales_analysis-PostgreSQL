# Retail_sales_analysis-PostgreSQL
SQL Project on Retail sales analysis done on PostgreSQL using PGAdmin4 IDE 

A SQL-based data analytics project exploring retail transaction data to
understand sales performance, customer purchasing behaviour,
product-category trends, monthly revenue patterns, and transaction
timing.

## Project Overview

This project uses SQL to clean, validate, and analyse a retail sales
dataset covering **1 January 2022 to 31 December 2023**. The analysis
begins with 2,000 transaction records and, after removing three records
containing missing values, uses **1,997 cleaned transactions**.

The project focuses on turning transaction-level data into business
insights through SQL table creation, data-quality checks, data cleaning,
aggregation, filtering, common table expressions (CTEs), window
functions, and `CASE` expressions.

## Project Objectives

-   Create a relational table for the retail transaction data.
-   Identify and remove records containing `NULL` values, following the
    supplied SQL logic.
-   Standardise abbreviated gender values (`M` and `F`) into readable
    labels.
-   Analyse sales revenue and transaction volume by product category.
-   Explore customer counts and demographic information.
-   Identify high-value transactions and the five highest-spending
    customers.
-   Compare monthly and yearly sales performance.
-   Identify the highest-revenue month in each year.
-   Classify transactions into Morning, Afternoon, and Evening shifts.
-   Translate query results into practical business observations.

## Repository Contents

  ---------------------------------------------------------------------------
  File                                    Description
  --------------------------------------- -----------------------------------
  `SQL - Retail Sales Analysis.csv`       Raw retail transaction dataset used
                                          in the project.

  `sql project 1.sql`                     SQL script containing table
                                          creation, data-cleaning statements,
                                          and analytical queries.

  `Retail_Sales_SQL_Project_Report.pdf`   Detailed project report describing
                                          the dataset, methodology, queries,
                                          results, recommendations, and
                                          limitations.

  `README.md`                             Project overview and instructions.
  ---------------------------------------------------------------------------

## Dataset Description

The supplied CSV contains **2,000 rows and 11 columns**. It records
transaction details, customer information, product categories,
quantities, costs, and sales values.

### Data dictionary

  -----------------------------------------------------------------------
  CSV column              SQL table column        Description
  ----------------------- ----------------------- -----------------------
  `transactions_id`       `transaction_id`        Unique transaction
                                                  identifier; primary key
                                                  in the SQL table.

  `sale_date`             `sale_date`             Date of the
                                                  transaction.

  `sale_time`             `sale_time`             Time of the
                                                  transaction.

  `customer_id`           `customer_id`           Customer identifier.

  `gender`                `gender`                Customer gender label
                                                  or code.

  `age`                   `age`                   Customer age.

  `category`              `category`              Product category:
                                                  Beauty, Clothing, or
                                                  Electronics.

  `price_per_unit`        `price_per_unit`        Price of one unit.

  `quantiy`               `quantity`              Number of units
                                                  purchased.

  `cogs`                  `cogs`                  Cost of goods sold for
                                                  the transaction.

  `total_sale`            `total_sale`            Total transaction sales
                                                  amount.
  -----------------------------------------------------------------------

**Import note:** The CSV uses the field names `transactions_id` and
`quantiy`, while the SQL table uses `transaction_id` and `quantity`. Map
these names during import or rename the CSV columns before loading.

## Tools and SQL Concepts

### Tools and data

-   **SQL / relational database:** Used to define the transaction table
    and perform the analysis. Exact compatibility depends on the
    database management system (DBMS).
-   **Postgre SQL**
-   **PgAdmin4**
-   **CSV:** Source file for transaction data.
-   **SQL script:** Contains the implementation of the cleaning and
    analysis workflow.

### SQL concepts used

-   `DROP TABLE IF EXISTS` and `CREATE TABLE` for table setup.
-   `DELETE` and `UPDATE` for data cleaning and standardisation.
-   `SELECT` and `WHERE` for retrieving and filtering records.
-   `GROUP BY` and aggregate functions such as `SUM()`, `COUNT()`,
    `AVG()`, and `ROUND()`.
-   `COUNT(DISTINCT ...)` for unique-customer counts.
-   `CASE` for time-of-day classification.
-   Common table expressions (CTEs) and `RANK()` window functions for
    ranking monthly sales.

## Methodology and Workflow

1.  **Source review:** Inspect the CSV structure, column names, date
    format, data types, and completeness.
2.  **Table creation:** Create the `retails_sales` table with
    `transaction_id` as the primary key.
3.  **Data loading:** Import the CSV, mapping the two mismatched column
    names and parsing dates in day-month-year format.
4.  **Data-quality checks:** Identify records containing `NULL` values.
5.  **Data cleaning:** Delete incomplete records according to the
    supplied SQL logic.
6.  **Standardisation:** Replace `M` with `Male` and `F` with `Female`.
7.  **Validation:** Check the cleaned row count, gender values, and
    transaction identifiers.
8.  **SQL analysis:** Execute the ten business-focused queries.
9.  **Reporting:** Interpret the results and document business insights,
    recommendations, and limitations.

## Data Cleaning

The raw dataset contains **three records** with missing values in
`price_per_unit`, `quantity` (CSV field `quantiy`), `cogs`, and
`total_sale`. The SQL cleaning logic deletes a row if any of the listed
analytical fields is `NULL`.

After deletion:

-   Raw records: **2,000**
-   Records removed: **3**
-   Cleaned records: **1,997**

Gender labels are standardised using `UPDATE` statements:

-   `M` → `Male`
-   `F` → `Female`

The cleaned transaction records contain **979 Male** and **1,018
Female** records. These are transaction counts, not counts of unique
individuals.

The cleaning approach follows the supplied SQL script. In a production
workflow, incomplete records should be investigated for possible
recovery or imputation before deletion.

## Business Questions and SQL Analysis

The project addresses the following ten questions:

1.  **Sales on a specific date:** Retrieve transactions made on 5
    November 2022. The report records 11 transactions with combined
    sales of 6,830.00.
2.  **Clothing transactions in November 2022:** Find Clothing
    transactions above a quantity threshold during November. The SQL
    script uses `quantity > 2`, while the presentation states
    `quantity > 10`. With a November-only date range, 29 transactions
    qualify at `> 2`, while none qualify at `> 10`.
3.  **Sales by product category:** Calculate total revenue and
    transaction count for Beauty, Clothing, and Electronics.
4.  **Average age for Beauty transactions:** Calculate the average age
    associated with Beauty transaction records.
5.  **High-value transactions:** Retrieve transactions with
    `total_sale > 1000`.
6.  **Gender-based category distribution:** Compare transaction counts
    for each gender and product-category combination.
7.  **Best-selling month in each year:** Aggregate monthly revenue and
    use `RANK()` to identify the highest-revenue month in each year.
8.  **Top five customers by spending:** Sum transaction sales for each
    customer and return the five highest totals.
9.  **Unique customers by category:** Count distinct customers
    represented in each product category.
10. **Transactions by time shift:** Use a `CASE` expression to classify
    transactions as Morning, Afternoon, or Evening.

## Key Findings

### Overall performance

  Metric                                        Result
  --------------------------------------- ------------
  Cleaned transactions                           1,997
  Distinct customers                               155
  Total revenue                             911,720.00
  Average transaction value                     456.54
  Median transaction value                      150.00
  Total units sold                               5,018
  Transactions above 1,000                         306
  Revenue from transactions above 1,000     475,600.00

The average transaction value is higher than the median, indicating that
higher-value transactions influence the average.

### Category performance

  --------------------------------------------------------------------------------
  Category        Transactions      Revenue      Revenue   Units sold       Unique
                                                   share                 customers
  ------------- -------------- ------------ ------------ ------------ ------------
  Beauty                   612   286,840.00        31.5%        1,535          141

  Clothing                 701   311,070.00        34.1%        1,785          149

  Electronics              684   313,810.00        34.4%        1,698          144
  --------------------------------------------------------------------------------

-   **Electronics** is the highest-revenue category, contributing
    313,810.00.
-   **Clothing** has the highest transaction count and the largest
    number of distinct customers.
-   Revenue is relatively balanced across the three categories.

### Annual and monthly performance

  Year     Transactions      Revenue
  ------ -------------- ------------
  2022              976   452,825.00
  2023            1,021   458,895.00

Revenue increased by approximately **1.34%** from 2022 to 2023.

December is the highest-revenue month in both years:

  Year   Highest-revenue month       Revenue
  ------ ----------------------- -----------
  2022   December                  72,880.00
  2023   December                  69,145.00

### Customer and demographic observations

-   The cleaned dataset contains 155 distinct customer IDs.
-   Customer ID **3** is the highest spender, with total spending of
    **38,440.00**.
-   The average age associated with Beauty transaction records is
    **40.39 years**.
-   The Beauty average is calculated across transaction records, not a
    deduplicated set of customers.

### Transaction timing

  Shift         Transactions   Share
  ----------- -------------- -------
  Evening              1,062   53.2%
  Morning                558   27.9%
  Afternoon              377   18.9%

Evening is the busiest shift, accounting for more than half of cleaned
transactions.

## Business Recommendations

-   Monitor category performance separately: Electronics leads revenue,
    while Clothing leads transaction volume and customer reach.
-   Investigate the September--December sales uplift using promotion
    calendars, stock availability, and holiday-season information.
-   Review evening staffing and checkout capacity because 53.2% of
    transactions occur during the Evening shift.
-   Develop retention analysis for the highest-spending customers.
-   Use customer-level demographic metrics where possible, rather than
    interpreting transaction counts as unique-customer behaviour.
-   Maintain a data-quality log that records the three excluded
    transaction IDs and reasons for exclusion.
-   Add profit and margin analysis using COGS; sales revenue alone does
    not measure profitability.
-   Automate monthly reporting for revenue, transaction volume, average
    basket value, and category mix.

## How to Run the Project

1.  Set up a relational database and connect to it using a SQL client
    compatible with the syntax in the supplied script.
2.  Open `sql project 1.sql`.
3.  Review the table-creation statement and execute the setup section.
4.  Import `SQL - Retail Sales Analysis.csv` into the table, mapping:
    -   `transactions_id` → `transaction_id`
    -   `quantiy` → `quantity`
5.  Ensure dates such as `01-01-2022` are parsed using the
    day-month-year convention and blank fields are loaded as SQL `NULL`.
6.  Run the data-quality checks.
7.  Execute the cleaning statements and gender standardisation updates.
8.  Validate the cleaned table.
9.  Run the ten analytical queries and review the results.

**Important:** The script drops and recreates the `retails_sales` table.
`DROP TABLE` removes the existing table and its data. Run the script in
a test database or ensure an appropriate backup is available; do not run
destructive statements against a production table without approval.

## Limitations and Technical Notes

-   **Missing values:** The supplied workflow deletes every row with a
    `NULL` in the listed fields. Recovery or imputation may be
    preferable in a production setting.
-   **Column-name mismatch:** The CSV fields `transactions_id` and
    `quantiy` differ from the SQL table fields `transaction_id` and
    `quantity`.
-   **November date boundary:** For a November-only filter, use
    `sale_date >= '2022-11-01' AND sale_date < '2022-12-01'`. Using
    `<= '2022-12-01'` can include 1 December.
-   **Quantity threshold inconsistency:** The presentation specifies
    `quantity > 10`, whereas the SQL script uses `quantity > 2`. Confirm
    the intended business rule before treating the result as definitive.
-   **Numeric precision:** The supplied table uses `FLOAT` for
    `price_per_unit`, `cogs`, and `total_sale`. `DECIMAL(p,s)` is
    generally preferable for currency-like values when exact decimal
    precision is important.
-   **Customer-level interpretation:** Age and gender summaries are
    based on transaction rows unless the query explicitly uses
    distinct-customer logic.
-   **Limited business context:** The dataset does not include product
    SKU, store, channel, promotion, inventory, return, or geographic
    fields.
-   **SQL dialect:** Date functions, aliases in `GROUP BY`, and
    row-limiting syntax can vary between DBMS platforms.

## Conclusion

This project demonstrates a practical SQL workflow for converting retail
transaction data into useful business summaries. After removing three
incomplete records and standardising gender labels, the cleaned dataset
contains 1,997 transactions, 155 distinct customers, and 911,720.00 in
recorded revenue.

The analysis identifies Electronics as the leading category by revenue,
December as the strongest month in both years, and Evening as the
busiest transaction period. It also highlights the highest-spending
customers and provides a foundation for further retail performance
analysis.

The project could be extended with product, store, promotion, inventory,
and margin data to support more detailed analysis and a broader retail
performance dashboard.



## Author
Harsh Singh
