CREATE TABLE staging_sales
LIKE sales_data;

INSERT INTO staging_sales
SELECT *
FROM sales_data;

SELECT * FROM staging_sales;

UPDATE staging_sales
SET `Date` =  str_to_date(`Date`,'%Y-%m-%d');

ALTER TABLE staging_sales
MODIFY COLUMN `Date` DATE;

SELECT * FROM staging_sales;

ALTER TABLE staging_sales
RENAME COLUMN `Order ID` TO `Order_ID`,
RENAME COLUMN `Total Sales` TO `Total_Sales`;

SELECT DISTINCT(product) AS products
FROM staging_sales
GROUP BY products;


SELECT *,
CASE
	WHEN product = 'Running Shoes' OR product = 'T-Shirt' OR product = 'Jeans' THEN 'Clothing'
    WHEN product = 'Smartwatch' OR product = 'Headphones' OR product = 'Smartphone' OR product = 'Laptop' THEN 'Tech'
    WHEN product = 'Washing Machine' OR product = 'Refrigerator' THEN 'Home Appliances'
    ELSE 'Book'
END AS product_catagory
FROM staging_sales;

ALTER TABLE staging_sales
ADD COLUMN product_catagory VARCHAR(100);

UPDATE staging_sales
SET product_catagory = (
SELECT
CASE
	WHEN product = 'Running Shoes' OR product = 'T-Shirt' OR product = 'Jeans' THEN 'Clothing'
    WHEN product = 'Smartwatch' OR product = 'Headphones' OR product = 'Smartphone' OR product = 'Laptop' THEN 'Tech'
    WHEN product = 'Washing Machine' OR product = 'Refrigerator' THEN 'Home Appliances'
    ELSE 'Book'
END AS product_catagory);

SELECT * FROM staging_sales;

SELECT COUNT(order_id) order_count,
product_catagory
FROM staging_sales
GROUP BY product_catagory
ORDER BY order_count DESC;

SELECT product, COUNT(product) product_sales,
product_catagory
FROM staging_sales
WHERE product_catagory = 'Tech'
GROUP BY product, product_catagory
ORDER BY product_sales DESC;

SELECT * 
FROM staging_sales
WHERE product = 'Smartphone'
ORDER BY `Date`;

SELECT COUNT(*),Product, `Status`
FROM staging_sales
WHERE Category = 'Electronics' AND `Status` = 'Cancelled'
GROUP BY Product,`Status`
ORDER BY COUNT(*) DESC, Product DESC;

SELECT COUNT(*),product_catagory, `Status`
FROM staging_sales
WHERE `Status` = 'Cancelled'
GROUP BY product_catagory,`Status`
ORDER BY COUNT(*) DESC, product_catagory DESC;

SELECT SUM(price), product_catagory, `Status`
FROM staging_sales
WHERE `Status` = 'Completed'
GROUP BY product_catagory,`Status`
ORDER BY SUM(price) DESC, product_catagory DESC;

SELECT SUM(price), product, product_catagory, `Status`
FROM staging_sales
WHERE `Status` = 'Completed'
GROUP BY product, product_catagory,`Status`
ORDER BY SUM(price) DESC, product_catagory DESC;


