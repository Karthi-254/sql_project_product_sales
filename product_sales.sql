create database sales;
use sales;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10, 2)
);

INSERT INTO Products (product_id, product_name, category, unit_price) VALUES
(101, 'Laptop', 'Electronics', 500.00),
(102, 'Smartphone', 'Electronics', 300.00),
(103, 'Headphones', 'Electronics', 30.00),
(104, 'Keyboard', 'Electronics', 20.00),
(105, 'Mouse', 'Electronics', 15.00);

CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_price DECIMAL(10, 2),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Sales (sale_id, product_id, quantity_sold, sale_date, total_price) VALUES
(1, 101, 5, '2024-01-01', 2500.00),
(2, 102, 3, '2024-01-02', 900.00),
(3, 103, 2, '2024-01-02', 60.00),
(4, 104, 4, '2024-01-03', 80.00),
(5, 105, 6, '2024-01-03', 90.00);

SELECT * FROM sales;
SELECT *FROM products;
/* Q1. LIST THE PRODUCT NAME ALONG WITH THEIR CORESSPONDING SALES COUNT*/
SELECT 
    p.product_name,
    SUM(s.quantity_sold) AS sales_count
FROM 
    Products p
JOIN 
    Sales s ON p.product_id = s.product_id
GROUP BY 
    p.product_name;
/*Q2. Find all sales where total price is greater than the average total price of all sales*/
SELECT *
FROM Sales
WHERE total_price > (SELECT AVG(total_price) FROM Sales);

/*Q3. Add a CHECK constraint to ensure quantity_sold is always greater than zero*/
ALTER TABLE Sales
ADD CONSTRAINT chk_quantity_positive
CHECK (quantity_sold > 0);
/*Q4. Create a view displaying product_sales_Info and total number of sales for each product*/
CREATE VIEW Product_Sales_Info AS
SELECT 
    p.product_id,
    p.product_name,
    p.category,
    p.unit_price,
    SUM(s.quantity_sold) AS total_sales
FROM 
    Products p
LEFT JOIN 
    Sales s 
ON 
    p.product_id = s.product_id
GROUP BY 
    p.product_id, p.product_name, p.category, p.unit_price;
    /*view*/
    SELECT *FROM Product_sales_Info;
