-- #data exploration

-- #count of rows
-- select count(*) from zepto;

-- #sample data 
-- select * from zepto
-- limit 10

-- #null values
-- select * from zepto 
-- where name is null 
-- or 
-- mrp is null
-- or discountpercent is null
-- or category is null
-- or availablequantity is null 
-- or discountedsellingprice is null
-- or weightingms is null
-- or outofstock is null
-- or quantity is null

-- #different prod category-- 
-- select distinct category from zepto
-- order by category

-- #product in stock vs out of stock
-- select outofstock , count(sku_id)
-- from zepto
-- group by outofstock

-- #product names presents multiple times
--  select name , count(sku_id) from zepto
--  group by name 
--  having count(sku_id)>1
--  order by count(sku_id) desc;

#data cleaning\
 -- prod with price 0
--  select * from zepto
--  where mrp = 0 or discountedsellingprice = 0

-- Convert paise to rupees
-- update zepto set mrp = mrp/100.0 , discountedsellingprice = discountedsellingprice/100.0

-- select mrp from zepto


####bussines insights questions solving
#Q1 find the top 10 best valued product based on the discount percenatge.
-- select distinct name, mrp , discountPercent from zepto
-- order by discountPercent desc 
-- limit 10


#Q2 WHAT ARE THE PRODUCT WITH HIGHER MRP BUT OUT OF STOCK
-- select distinct name , mrp from zepto 
-- where outOfStock = 1 and  mrp > 300
-- order by mrp desc 

#Q3 CALCULATE ESTIMATED REVENUE FOR EACH CATEGORY
-- Select category , sum(discountedsellingprice * availableQuantity) as revenue from zepto 
-- group by category

#Q4 FIND ALL PRODUCT WHERE MRP IS GREATER THEN 500 AND DISCOUNT IS LESS THAN 10%
-- select distinct name , mrp , discountpercent from zepto
-- where mrp > 500
-- and discountPercent < 10
-- order by discountPercent desc


#Q5 IDENTIFY THE TOP 5 CATEGORY OFFERING THE HIGHEST AVERAGE DISCOUNT PERCENTAGE.
-- SELECT category , round(avg(discountpercent),2) as avgdiscount from zepto
-- group by category
-- order by avgdiscount desc 
-- limit 5

#Q6 FIND THE PRIZE PER GRAM FOR PROD ABOVE 100G AND SORT BY BEST values
-- SELECT distinct name , (discountedSellingPrice/weightInGms) as prizepergram from zepto 
-- where weightInGms > 100 
-- order by prizepergram desc

#Q7 GROUP THE PROD INTO CATEGORY LOW , MEDIUM , BULK
-- SELEct distinct name , weightingms,
-- case when weightingms < 1000 then 'low'
--  when weightingms < 5000 then 'medium'
-- else 'bulk'

-- end as weight_category 
-- from zepto


#Q8 WHAT IS TOTAL OVERALL INVEMTORY WEIGHT PER CATEGORY
-- SELECT category , sum(weightingms*availableQuantity) as inventry_weight 
-- from zepto 
-- group by category