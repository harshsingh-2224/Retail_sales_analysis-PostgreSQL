
-- create table 

DROP TABLE  IF EXISTS retails_sales ;

CREATE TABLE retails_sales(
      transaction_id INT ,
	  sale_date DATE,
	  sale_time TIME,
	  customer_id INT,
	  gender VARCHAR(15),
	  age INT,
	  category VARCHAR(15),
	  price_per_unit FLOAT,
	  quantity INT,
	  cogs FLOAT,
	  total_sale FLOAT,
	  PRIMARY KEY (transaction_id)



);

SELECT * FROM retails_sales;


-- data cleaning 
-- checking the null values present 


--either this (check all and dlt all one by one )
SELECT * FROM retails_sales WHERE transaction_id IS NULL;
SELECT * FROM retails_sales WHERE sale_date IS NULL;
SELECT * FROM retails_sales WHERE sale_time IS NULL;
SELECT * FROM retails_sales WHERE customer_id IS NULL;
SELECT * FROM retails_sales WHERE gender IS NULL;
SELECT * FROM retails_sales WHERE age IS NULL;
SELECT * FROM retails_sales WHERE category IS NULL;
SELECT * FROM retails_sales WHERE price_per_unit IS NULL;
SELECT * FROM retails_sales WHERE quantity IS NULL;
SELECT * FROM retails_sales WHERE cogs IS NULL;
SELECT * FROM retails_sales WHERE total_sale IS NULL;

-- or 

SELECT * FROM retails_sales WHERE transaction_id IS NULL
       OR sale_date IS NULL
	   OR sale_time IS NULL
	   OR customer_id IS NULL
	   OR gender IS NULL
	   OR age IS NULL
	   OR category IS NULL
	   OR price_per_unit IS NULL
	   OR quantity IS NULL
	   OR cogs IS NULL
	   OR total_sale IS NULL;

-- THIS GIVES ALL THE RECORDS WHICH HAVE ANY NULL VALUES 

-- NOW , deleting all records containing null values 

DELETE FROM retails_sales WHERE transaction_id IS NULL
       OR sale_date IS NULL
	   OR sale_time IS NULL
	   OR customer_id IS NULL
	   OR gender IS NULL
	   OR age IS NULL
	   OR category IS NULL
	   OR price_per_unit IS NULL
	   OR quantity IS NULL
	   OR cogs IS NULL
	   OR total_sale IS NULL;
-- THREE ROWS DELETED (NULL VALUES)
--NOW, NEW UPDATED RECORD 

SELECT * FROM retails_sales;


--replace M/F with Male/Female 
-- get unique genders using DISTINCT 

SELECT DISTINCT gender FROM retails_sales;

UPDATE retails_sales 
    SET gender = 'Male'
	WHERE gender = 'M';

UPDATE retails_sales 
    SET gender = 'Female'
	WHERE gender = 'F';

SELECT DISTINCT gender FROM retails_sales;

--verify the cleaned data--
SELECT * FROM retails_sales;

--now , buisness statement questions--

--question 1--
--Sales on a Specific Date: Retrieve transactions made on November 5, 2022--

SELECT * FROM retails_sales WHERE sale_date='2022-11-05';

--question 2--
--Identify Clothing transactions with quantities greater than 2 during November 2022--

SELECT * FROM retails_sales WHERE
        category ='Clothing'
		AND quantity > '02' 
		AND sale_date >='2022-11-01'
        AND sale_date <='2022-12-01'
		order by quantity ;
	--ORDER BY quantity DESC

--question 3--
--Calculate total sales revenue and transaction counts for each category.--

SELECT category, SUM(total_sale) as total_revenue , COUNT(category) as total_transaction FROM retails_sales
       GROUP BY category ;


--question 4--
--Calculate the average age of customers purchasing Beauty products.--

SELECT ROUND(AVG(age),2) as avg_age FROM retails_sales
       WHERE category='Beauty' ;

--question 5--
--Identify transactions with sales exceeding 1,000.--

SELECT * FROM retails_sales WHERE total_sale >'1000'
      ORDER BY total_sale DESC;


--question 6--
--Compare transaction counts by gender and product category.--

SELECT  gender, category, COUNT(category) as total_transaction FROM retails_sales
       GROUP BY gender, category ;


--question 7--
--Identify the best-selling month in each year based on total revenue.--

WITH monthly_sales AS (
     SELECT
	       EXTRACT(YEAR FROM sale_date) AS year,
		   EXTRACT(MONTH FROM sale_date) AS month,
		   SUM(total_sale) AS total_sales,
		   RANK() OVER ( PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY SUM(total_sale) DESC
		                ) AS rnk
						         FROM retails_sales
								 GROUP BY year,month  --1,2 also works--
                        ) 
                        SELECT * FROM monthly_sales
						WHERE rnk ='1';


--question 8--
--Identify customers with the highest total spending(top 5).--


SELECT customer_id , SUM(total_sale) AS total_sale 
       FROM retails_sales 
	   GROUP BY customer_id
	   ORDER BY SUM(total_sale) DESC LIMIT 5;



--question 9--
--Calculate the number of unique customers purchasing from each category.--


SELECT category , COUNT(DISTINCT customer_id) AS No_of_customers
       FROM retails_sales 
	   GROUP BY category 
	   ORDER BY No_of_customers DESC;



--question 10--
--Analyze transaction counts across Morning, Afternoon, and Evening shifts.
--morning before 12 pm
--afternoon 12pm to 6 pm 
--evening after 6 pm--

-- we will use CASE satatement (like condtitional if/else)

SELECT *,
      CASE 
	      WHEN sale_time < '12:00:00'  THEN 'MORNING'
		  WHEN sale_time < '18:00:00'  THEN 'AFTERNOON'
		  ELSE 'EVENING'
		  END AS shift
		  FROM retails_sales ;


SELECT 
      CASE 
	      WHEN sale_time < '12:00:00'  THEN 'MORNING'
		  WHEN sale_time < '18:00:00'  THEN 'AFTERNOON'
		  ELSE 'EVENING'
		  END AS shift
		  FROM retails_sales ;
		  

SELECT 
      CASE 
	      WHEN sale_time < '12:00:00'  THEN 'MORNING'
		  WHEN sale_time < '18:00:00' THEN 'AFTERNOON'
		  ELSE 'EVENING'
		  END AS shift,
		  COUNT(*) AS total_orders FROM retails_sales 
		  GROUP BY shift
		  ORDER BY total_orders DESC;




--==completed==--

