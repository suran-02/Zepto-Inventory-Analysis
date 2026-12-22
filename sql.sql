create table zepto(
	sku_id SERIAL PRIMARY KEY,
	category VARCHAR(120),
	name VARCHAR(150) NOT NULL,
	mrp NUMERIC(8,2),
	discountPercent NUMERIC(5,2),
	availableQuantity INTEGER,
	discountedSellingPrice NUMERIC(8,2),
	weightInGms INTEGER,
	outOfStock BOOLEAN,
	quantity INTEGER
);

-- data exploration

-- count of rows
select count(*) from zepto

-- sample data
select * from zepto
limit 2

--null values
select * from zepto 
where name IS NULL
OR 
category is null
or 
mrp is null
or
discountPercent is null
or
availableQuantity is null
or
discountedSellingPrice is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null

-- different product categoiory
select distinct category
from zepto
order by category

-- products in stoch vs out of stock
select outOfStock,count(aku_id)
from zepto
group by outOfStock

-- product names present multiple times
select name, count(sku_id) as "numbers of skus"
from zepto
group by name
having count(sku_id)>1
order by count(sku_id) desc;


-- data cleaning

-- product with price = 0
select * from zepto
where mrp = 0 or discountedSellingPrice = 0

delete from zepto
where mrp = 0

-- convert paise to rupees
update zepto
set mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;


-- Q1. Find the top 10 best-value products based on the discount percentage.
-- (in other words, which products have the highest dicount percentage)
select distinct name,mrp,discountpercent 
from zepto
order by discountpercent desc
limit 10

-- Q2. What are the products with High MRP but Out of Stock
select distinct name,mrp
from zepto
where outofstock = TRUE and mrp > 300
order by mrp desc

-- Q3. Calculate Estimated Revenue for each category
select category, 
sum(discountedSellingPrice * availableQuantity) as estimated_revenue
from zepto
group by category
order by estimated_revenue

-- Q4. FInd all products where MRP is greater than 500/- and discount is less than 10%
select distinct name,mrp, discountpercent
from zepto
where mrp > 500 and discountpercent < 10
order by discountpercent desc, mrp desc

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
select category, round(avg(discountpercent),2) as avg_dis
from zepto
group by category
order by avg_dis desc
limit 5

-- Q6. Find the price per gram for products above 100g and sort by best value

select distinct name, weightingms, discountedsellingprice,
round(discountedsellingprice/weightingms,2) as price_per_gram
from zepto
where weightingms >= 100
order by price_per_gram

-- Q7. Group the products into categories like low, medium and bulk

select distinct name, weightingms,
case when weightingms < 1000 then 'low'
	when weightingms < 5000 then 'medium'
	else 'bulk'
	end as weight_category
from zepto

-- Q8. What is the Total inventory weight per category

select category,
sum(weightingms*availablequantity) as total_weight
from zepto
group by category
order by total_weight