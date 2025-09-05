-- ETL Pipeline for Hardware Sales Data

-- Step 1: Create database
CREATE DATABASE IF NOT EXISTS hardware_sales;
USE hardware_sales;

-- Step 2: Create staging table
CREATE TABLE IF NOT EXISTS staging_sales (
    order_id INT,
    product VARCHAR(50),
    category VARCHAR(50),
    region VARCHAR(50),
    sales INT,
    revenue DECIMAL(10,2),
    date DATE
);

-- Step 3: Create star schema (fact + dimension)
CREATE TABLE IF NOT EXISTS dim_product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS dim_region (
    region_id INT AUTO_INCREMENT PRIMARY KEY,
    region_name VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS fact_sales (
    order_id INT PRIMARY KEY,
    product_id INT,
    region_id INT,
    sales INT,
    revenue DECIMAL(10,2),
    date DATE,
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    FOREIGN KEY (region_id) REFERENCES dim_region(region_id)
);
