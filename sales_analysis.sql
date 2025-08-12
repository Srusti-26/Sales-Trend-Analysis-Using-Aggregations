-- Set date format
SET datestyle = 'ISO, DMY';

-- Monthly Order Volume
\o monthly_order_volume.csv
SELECT TO_CHAR(order_date, 'YYYY-MM') AS month_year,
       COUNT(order_id) AS order_volume
FROM orders
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY month_year;
\o

-- Monthly Growth Rate
\o monthly_growth_rate.csv
WITH monthly_orders AS (
  SELECT TO_CHAR(order_date, 'YYYY-MM') AS month_year,
         COUNT(order_id) AS order_volume
  FROM orders
  GROUP BY TO_CHAR(order_date, 'YYYY-MM')
)
SELECT month_year,
       order_volume,
       ROUND(
         (order_volume - LAG(order_volume) OVER (ORDER BY month_year))::NUMERIC
         / NULLIF(LAG(order_volume) OVER (ORDER BY month_year), 0) * 100, 2
       ) AS growth_rate_percent
FROM monthly_orders;
\o

-- Top Cities
\o top_cities.csv
SELECT city,
       COUNT(order_id) AS total_orders
FROM orders
GROUP BY city
ORDER BY total_orders DESC
LIMIT 5;
\o

-- State-wise Monthly Trends
\o state_monthly_trends.csv
SELECT state,
       TO_CHAR(order_date, 'YYYY-MM') AS month_year,
       COUNT(order_id) AS order_volume
FROM orders
GROUP BY state, TO_CHAR(order_date, 'YYYY-MM')
ORDER BY state, month_year;
\o

-- Yearly Summary
\o yearly_summary.csv
SELECT EXTRACT(YEAR FROM order_date) AS year,
       COUNT(order_id) AS total_orders
FROM orders
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY year;
\o
