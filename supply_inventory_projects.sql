CREATE DATABASE supply_chain_db;
USE supply_chain_db;

# Create TABLE STRUCTURE

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_cost DECIMAL(10,2),
    selling_price DECIMAL(10,2)
);
CREATE TABLE inventory (
    product_id INT,
    warehouse VARCHAR(50),
    stock_on_hand INT,
    reorder_level INT,
    last_restock_date DATE
);
CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    product_id INT,
    order_date DATE,
    quantity_sold INT
);
CREATE TABLE suppliers (
    supplier_id INT,
    supplier_name VARCHAR(100),
    product_id INT,
    lead_time_days INT,
    supplier_rating INT
);

# DATA UNDERSTANDING ANALYSIS

SELECT * FROM products LIMIT 5;
SELECT * FROM inventory LIMIT 5;
SELECT * FROM sales LIMIT 5;
SELECT * FROM suppliers LIMIT 5;

#INVENTORY ANALYSIS
  
      #Identify STOCKOUTS

SELECT product_id
FROM inventory
WHERE stock_on_hand = 0;

     # Products BELOW REORDER LEVEL

SELECT 
    product_id,
    stock_on_hand,
    reorder_level
FROM inventory
WHERE stock_on_hand < reorder_level;

     #Join product names

SELECT p.product_name, i.stock_on_hand, i.reorder_level
FROM inventory i
JOIN products p
ON i.product_id = p.product_id
WHERE i.stock_on_hand < i.reorder_level;

#SALES & DEMAND ANALYSIS
	 #Total sales per product

SELECT product_id, SUM(quantity_sold) AS total_units_sold
FROM sales
GROUP BY product_id
ORDER BY total_units_sold DESC;

     #High-demand products
SELECT p.product_name, SUM(s.quantity_sold) AS total_sales
FROM sales s
JOIN products p
ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

#Inventory Turnover Ratio
SELECT p.product_name,
       SUM(s.quantity_sold) / AVG(i.stock_on_hand) AS inventory_turnover
FROM sales s
JOIN inventory i ON s.product_id = i.product_id
JOIN products p ON p.product_id = s.product_id
GROUP BY p.product_name;

#SUPPLIER PERFORMANCE ANALYSIS
      #Average lead time per supplier

SELECT supplier_name, AVG(lead_time_days) AS avg_lead_time
FROM suppliers
GROUP BY supplier_name;

      #Poor suppliers

SELECT supplier_name, supplier_rating, lead_time_days
FROM suppliers
WHERE supplier_rating <= 3;


