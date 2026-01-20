create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountpercent NUMERIC(5,2),
availablequantity INTEGER,
discountedsellingprice NUMERIC(8,2),
weightingms INTEGER,
outofstock BOOLEAN,
quantity INTEGER
);

-- data exploration

-- count of rows
select count(*)from zepto;

-- sample data
select *from zepto
limit 20;
-- null values

select* from zepto
where name is NULL
OR
category is NULL
OR
mrp is NULL
OR
discountpercent is NULL
OR
availablequantity is NULL
OR
discountedsellingprice is NULL
OR
weightingms is NULL
OR
outofstock is NULL
OR
quantity is NULL;

-- different product category
SELECT distinct category from zepto
order by Category;

-- stock vs out of stock

select outOfStock, count(*) from zepto
group by outOfStock;

-- product name multiple times

select name,count(*)as"Number of SKUs"
from zepto
group by name
having count(*) > 1
order by count(*) desc;

-- data cleaning

-- product with price = 0
SELECT * FROM zepto
where mrp=0 or discountedSellingPrice=0;
SET SQL_SAFE_UPDATES = 0; 

DELETE FROM zepto
WHERE mrp=0

-- convert paise to rupees

UPDATE zepto
SET mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

SELECT mrp,discountedSellingPrice FROM zepto;

-- Q1. Find the top 5 best-value products based on the discount percentage.

SELECT DISTINCT  name,mrp,discountpercent FROM zepto
ORDER BY discountPercent DESC
LIMIT 5;

-- Q2. what are products with high  mrp but outofstock.

SELECT DISTINCT name, mrp
FROM zepto
WHERE outofstock = 'TRUE'
  AND mrp > 300
ORDER BY mrp DESC;

-- Q3.calculate estimated revenue for each category.

SELECT category,
SUM(discountedsellingprice*availablequantity) AS total_revenue
FROM zepto
GROUP BY Category
ORDER BY total_revenue;

-- Q4. find all products where mrp is greather than 500 rps and discount is less than 10%.

SELECT DISTINCT name, mrp ,discountPercent FROM zepto
WHERE mrp > 500 AND discountpercent<10
ORDER BY mrp DESC,discountpercent DESC;

-- Q5. Identify the top 5 category offering the highest average discount percentage.

SELECT category ,
ROUND(AVG(discountpercent),2)AS avg_discount
FROM zepto 
GROUP BY category 
ORDER BY avg_discount DESC
LIMIT 5;

-- Q6. Find the price per gram for products above 100g and sort by best value.

SELECT DISTINCT name, weightInGms,discountedsellingprice,
ROUND(discountedsellingprice/weightInGms,2) AS price_per_gram
FROM zepto
WHERE weightInGms>=100
ORDER BY price_per_gram;

-- Q7. Group the products into categories like low,medium,bulk.

SELECT DISTINCT name,weightInGms,
CASE WHEN weightInGms<1000 THEN 'lOW'
WHEN weightInGms<5000 THEN 'Medium'
ELSE'Bulk'
END AS Weight_category
from zepto;

-- Q8. What is the total inventory weight per category.

SELECT category,
SUM(weightInGms*availableQuantity)AS total_Weight
FROM zepto
GROUP BY category
ORDER BY total_weight;
