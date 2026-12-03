-- Database
create database amazon_db;
use amazon_db;
-- Table
create table amazon_raw(
	product_id varchar(50),
	product_name text,
	category text,
	discounted_price varchar(50),
	actual_price varchar(50),
	discount_percentage varchar(50),
	rating varchar(50),
	rating_count varchar(50),
	about_product text,
	user_id text,
	user_name text,
	review_id varchar(50),
	review_title varchar(50),
	review_content varchar(50),
	img_link text,
	product_link text
);
select * from amazon_raw;
-- import csv
BULK INSERT amazon_raw
FROM 'C:\Users\M.A Computer\Downloads\amazon(1).csv'
WITH(
	FORMAT='CSV',
	FIRSTROW = 2
);

-- EDA
SELECT 
	product_id,
	count(*) as row_occurrences
FROM amazon_raw 
GROUP BY product_id
HAVING COUNT(*) >1
ORDER BY row_occurrences DESC LIMIT 15;

-- DATA CLEASNING
SELECT 
	TRIM(product_id) as product_id,
	TRIM(product_name) as product_name,
	CASE WHEN TRIM(rating) REGEXP '^[0-5](\\.[0-9]+)?$' 
		THEN CAST(TRIM(rating) as DECIMAL(3,2))
		ELSE NULL
		END AS rating,
	REPLACE(TRIM(rating_count), ',', '') as rating_count,
	review_title,
	review_content,
	product_link
FROM amazon_raw
WHERE product_id IS NOT NULL AND
	TRIM(product_id) != '' ;
SELECT *,
	ROW_NUMBER() OVER(PARTITION BY product_id
	ORDER BY COALESCE(rating_count, 0) DESC) AS rn
FROM amazon_raw 
WHERE actual_price IS NOT NULL
	AND discounted_price IS NOT NULL
	AND actual_prce IS NOT NULL;
SELECT
	product_id,
	product_name,
	main_category,
	sub_category, actual_price,
	discounted_price,
	ROUND(actual_price - discounted_price, 2) as "SAVING AMOUNT",
	ROUND(((actual_price - discounted_price, 2)/actual_price) * 100, 2) as "DISCOUNT %"
	ROUND(rating, 2) as rating_count,
	review_title,
	product_link
FROM amazon_raw;
ALTER TABLE amazon_raw
	ADD PRIMARY KEY(product_id)
	ADD INDEX amazon_idx(main_category);

-- ANALYSIS
-- CATEGORY PERFORMANCE
SLECT
	main_category,
	COUNT(*) AS product_count,
	ROUND(AVG(actual_price), 2) AS avg_price,
	ROUND(AVG(discounted_price), 2) AS avg_discounted_price,
	ROUND(AVG(discount_pct), 2) as avg_discount_pct,
	ROUND(AVG(rating), 2) as avg_rating,
	SUM(rating_count) as total_ratings
FROM amazon_raw
group by main_category
HAVING COUNT(*) >= 5
ORDER BY total_ratings desc;
-- TOP PRODUCTS
SELECT 
	main_category,
	product_id,
	LEFT(product_name, 70) AS "short product name",
	actual_price,
	discounted_price,
	discounr_pct,
	rating,
	rating_count,
	DENSE_RANK() OVER(PARTITION BY product_id order by rating desc, ORDER BY rating_count DESC) AS category_rank
FROM amazon_raw
WHERE rating_count >= 100
	category_rank <= 3
	ORDER BY category_rank;
-- DISCOUNT 
SELECT
	COUNT(*) AS TOTALS
	CASE WHEN discount_pct < 20 THEN 'LOW'
		 WHEN discount_pct < 40 THEN 'MODERATE'
		 WHEN discount_pct < 60 THEN 'HIGH'
		 ELSE 'AGGRESSIVE'
		 END AS discount_tier
FROM amazon_raw
group by discount_tier
ORDER BY discount_tier desc;

SELECT *,
	AVG(rating) over(PARTITION BY main_category) AS avg_cat_rating,
	AVG(rating_count) OVER(PARTITION BY rating_count) as avg_rating_count
FROM amazon_raw;
-- PRICE TIER
WITH price_teirs AS(
	SELECT 
		main_category,
		CASE WHEN discounted_price < 500 THEN 'small discount',
			WHEN discount_price < 2000 THEN 'MID-RANGE'
			WHEN discount_pice <10000 THEN 'FLAG'
			ELSE 'ALERT'
			END AS price_tier,
		rating_count
	FROM amazon_raw
)
SELECT
	price_tier,
	COUNT(*) AS "total price tier",
	SUM(rating_count) as total_reviews
FROM price_tiers
group by price_tier;