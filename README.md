

# Sales Trend Analysis Using Aggregations

## Objective

The goal of this project is to analyze monthly revenue and order volume trends using SQL aggregation functions.
This task demonstrates data wrangling, time-based grouping, and trend analysis skills essential for business intelligence and analytics roles.

---

## Project Structure
```text
Sales-Trend-Analysis-Using-Aggregations/
│
├── dataset/                     – Raw datasets used for analysis
├── outputs/                     – Screenshots
├── Dashboard/                   – Interactive dashboard and image
├── monthly\_growth\_rate.csv      – Monthly growth rate of sales
├── monthly\_order\_volume.csv     – Monthly order counts
├── state\_monthly\_trends.csv     – Trends segmented by state
├── top\_cities.csv               – Top cities by sales
├── yearly\_summary.csv           – Year-over-year summary
├── sales\_analysis.sql           – Main SQL script
└── README.txt                   – Project documentation
```
---

## Tools & Technologies

* Database: PostgreSQL / MySQL / SQLite
* Languages: SQL
* Aggregations: `SUM()`, `COUNT(DISTINCT ...)`, `AVG()`
* Date Functions: `EXTRACT()` for month/year
* Other SQL Features: `GROUP BY`, `ORDER BY`, `LIMIT`
* Data Visualization: Power BI (dashboard)

---

## Analysis Performed with SQL Code

### 1. Monthly Revenue Calculation

```sql
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY order_year, order_month
ORDER BY order_year, order_month;
```

**Purpose:** Identifies revenue trends across months to detect seasonal patterns.

---

### 2. Monthly Order Volume

```sql
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY order_year, order_month
ORDER BY order_year, order_month;
```

**Purpose:** Tracks changes in customer purchase frequency over time.

---

### 3. Top 3 Months by Sales

```sql
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY order_year, order_month
ORDER BY total_revenue DESC
LIMIT 3;
```

**Purpose:** Highlights high-revenue periods for targeted marketing campaigns.

---

### 4. State-wise Monthly Trends

```sql
SELECT
    state,
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY state, order_year, order_month
ORDER BY state, order_year, order_month;
```

**Purpose:** Shows performance variations between different states.

---

### 5. Top Cities by Sales

```sql
SELECT
    city,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY city
ORDER BY total_revenue DESC;
```

**Purpose:** Identifies cities contributing the most to overall revenue.

---

### 6. Yearly Summary & Growth Rate

```sql
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders,
    (SUM(amount) - LAG(SUM(amount)) OVER (ORDER BY EXTRACT(YEAR FROM order_date))) 
        / LAG(SUM(amount)) OVER (ORDER BY EXTRACT(YEAR FROM order_date)) * 100 AS revenue_growth_percentage
FROM orders
GROUP BY order_year
ORDER BY order_year;
```

**Purpose:** Calculates year-over-year revenue growth and order changes.

---

## Dashboard

The interactive Power BI dashboard provides a consolidated view of:

* Monthly revenue trends
* Order volume trends
* Top cities and states by sales
* Growth rates over time

![Sales Performance Dashboard](Dashboard/Sales%20Performance%20Dashboard.jpeg)

---

## Key Insights

* Revenue shows clear seasonal peaks in certain months.
* A small group of cities generates a large share of sales.
* Certain states have consistent month-on-month growth.
* Yearly growth in both revenue and orders is positive.

---

## Skills Demonstrated

* Advanced SQL aggregation techniques
* Time-based grouping and trend analysis
* Handling NULLs in aggregate calculations
* Dashboard design in Power BI
* Turning raw data into business insights

---

## How to Run

1. Import the dataset from the `dataset` folder into your database.
2. Open and execute queries from `sales_analysis.sql`.
3. View the generated CSVs for detailed outputs.
4. Open `Sales Performance Dashboard.pbix` in Power BI or view the JPEG dashboard for visual insights.

---

