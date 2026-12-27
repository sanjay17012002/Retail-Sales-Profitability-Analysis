-- MySQL 8; import data.csv using Table Data Import Wizard into sales after creating table.
CREATE TABLE sales (order_id INT PRIMARY KEY, `date` DATE, category VARCHAR(30), revenue INT, cost INT);
SELECT COUNT(*) AS records, SUM(revenue) AS total_amount, SUM(cost) AS total_cost FROM sales;
SELECT category, COUNT(*) AS records, SUM(revenue) AS amount, SUM(revenue-cost) AS profit FROM sales GROUP BY category;
SELECT DATE_FORMAT(`date`,'%Y-%m') AS month, SUM(revenue) AS amount FROM sales GROUP BY month ORDER BY month;
SELECT SUM(revenue-cost)/NULLIF(SUM(revenue),0)*100 AS margin_pct FROM sales;
