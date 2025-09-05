-- Example SQL Queries

-- Total revenue by category
SELECT category, SUM(revenue) as total_revenue
FROM staging_sales
GROUP BY category;

-- Sales by region
SELECT region, SUM(sales) as total_sales
FROM staging_sales
GROUP BY region;

-- Top performing products
SELECT product, SUM(revenue) as total_revenue
FROM staging_sales
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 5;
