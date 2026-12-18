create database mp;
use mp;

 SHOW TABLES;

SELECT * FROM mega_project_cleaned_data;

-- Q1: What is the total revenue generated my Male vs Female customers?  
SELECT gender,SUM(purchase_amount) AS revenue
FROM mega_project_cleaned_data
GROUP BY gender;

-- Q2: Which customers used discount but still spent more than average purchase amount?
SELECT customer_id, purchase_amount
FROM mega_project_cleaned_data
WHERE discount_applied = 'Yes' AND purchase_amount >= (SELECT AVG(purchase_amount) FROM mega_project_cleaned_data)

-- Q3: Which are the top 5 products with the highest average review rating?
SELECT item_purchased, AVG(review_rating) AS "Average Product Rating"
FROM mega_project_cleaned_data
GROUP BY item_purchased
ORDER BY AVG(review_rating) DESC
LIMIT 5;

-- Q4: Compare the average purchase amount between standard and express shipping
SELECT shipping_type, AVG(purchase_amount) AS "Average Purchase Amount"
FROM mega_project_cleaned_data
WHERE shipping_type IN ('Express','Standard')
GROUP BY (shipping_type);

-- Q5: Do subscribed customers spend more? Compare average spend and total revenue between subscribers and non-subscribers
SELECT subscription_status, COUNT(customer_id) AS "Total Customers", AVG(purchase_amount) AS "Total Spent", SUM(purchase_amount) AS "Total Revenue"
FROM mega_project_cleaned_data
GROUP BY subscription_status;

-- Q6: Which 5 products have the highest percentage of purchases with discounts applied?
SELECT item_purchased, SUM(CASE WHEN discount_applied="Yes" THEN 1 ELSE 0 END)/COUNT(*)*100 as "Discount Rate"
FROM mega_project_cleaned_data
GROUP BY item_purchased
ORDER BY SUM(CASE WHEN discount_applied="Yes" THEN 1 ELSE 0 END)/COUNT(*)*100 DESC
LIMIT 5;

-- Q7:Segment customers into New,Returning , and Loyal based on their total number of previous purchases, and show the count of each segment
WITH customer_type AS(
SELECT customer_id, previous_purchases,
CASE 
    WHEN previous_purchases = 1 THEN "New"
    WHEN previous_purchases BETWEEN 2 AND 10 THEN "Returning"
    ELSE "Loyal"
    END AS customer_segment    
FROM mega_project_cleaned_data
)
SELECT customer_segment, COUNT(*) AS "Number of Customers"
FROM customer_type
GROUP BY customer_segment;

-- Q8: Which are the top 3 most purchased products within each category? 
WITH item_counts AS(
SELECT category,
item_purchased,
COUNT(customer_id) AS total_orders,
ROW_NUMBER() OVER(PARTITION BY category ORDER BY COUNT(customer_id) DESC) AS item_rank
FROM  mega_project_cleaned_data
GROUP BY category, item_purchased 
)
SELECT item_rank,category,item_purchased,total_orders
FROM item_counts
WHERE item_rank <= 3;

-- Q9: Are customers who are repeat buyers (more than 5 previous purchases) also likely to subscribe?
SELECT subscription_status, COUNT(customer_id) AS repeat_buyers
FROM mega_project_cleaned_data
WHERE previous_purchases > 5
GROUP BY subscription_status;

-- Q10: What is the revenue contriibution if each age group?
SELECT age_groups, SUM(purchase_amount) AS total_revenue
FROM mega_project_cleaned_data
GROUP BY age_groups
ORDER BY total_revenue DESC;