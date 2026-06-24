-- Preview Data
SELECT *
FROM zomato
LIMIT 10;

-- Q1) How many restaurants exist?
SELECT COUNT(DISTINCT restaurant_name) AS total_restaurants
FROM zomato;

-- Q2) Top 10 locations by restaurant count
SELECT
location,
COUNT(*) AS restaurant_count
FROM zomato
GROUP BY location
ORDER BY restaurant_count DESC
LIMIT 10;

-- Q3) Average rating by location
SELECT
location,
ROUND(AVG(restaurant_rating)::numeric, 2) AS avg_rating
FROM zomato
GROUP BY location
ORDER BY avg_rating DESC;

-- Q4) Which locations are the most expensive?
SELECT
location,
ROUND(AVG(cost)::numeric, 2) AS avg_cost
FROM zomato
GROUP BY location
ORDER BY avg_cost DESC;

-- Q5) Which restaurant formats dominate Bangalore?
SELECT
restaurant_type,
COUNT(*) AS restaurant_count
FROM zomato
GROUP BY restaurant_type
ORDER BY restaurant_count DESC;

-- Q6) Restaurant Premium Segmentation
SELECT
restaurant_name,
rating_category,
cost_category,
CASE
WHEN rating_category = 'Highly Rated'
AND cost_category = 'High End'
THEN 'Luxury'

```
    WHEN rating_category = 'Highly Rated'
         AND cost_category = 'Mid Range'
    THEN 'Premium'

    ELSE 'Non Premium'
END AS restaurant_segment
```

FROM zomato;

-- Q7) Do restaurants offering online ordering receive better ratings?
SELECT
online_order,
ROUND(AVG(restaurant_rating)::numeric, 2) AS avg_rating
FROM zomato
GROUP BY online_order
ORDER BY avg_rating DESC;

-- Q8) Does table booking correlate with higher ratings?
SELECT
book_table,
ROUND(AVG(restaurant_rating)::numeric, 2) AS avg_rating
FROM zomato
GROUP BY book_table
ORDER BY avg_rating DESC;

-- Q9) How many restaurants are Low, Mid, and Highly Rated?
SELECT
rating_category,
COUNT(*) AS restaurant_count
FROM zomato
GROUP BY rating_category;

-- Q10) What percentage of restaurants are Budget, Mid Range, and High End?
SELECT
cost_category,
COUNT(*) AS restaurant_count,
COUNT(*) * 100.0 / (SELECT COUNT(*) FROM zomato) AS percentage
FROM zomato
GROUP BY cost_category;

-- Q11) Are High-End restaurants actually rated better?
SELECT
cost_category,
ROUND(AVG(restaurant_rating)::numeric, 2) AS avg_rating
FROM zomato
GROUP BY cost_category
ORDER BY avg_rating DESC;

-- Q12) Which restaurants are highly rated and have sufficient customer engagement?
SELECT
restaurant_name,
COUNT(*) AS restaurant_records
FROM zomato
WHERE rating_category = 'Highly Rated'
GROUP BY restaurant_name
HAVING SUM(votes) > 200
ORDER BY restaurant_records DESC;

-- Q13) Top Restaurants by Customer Engagement
SELECT
restaurant_name,
SUM(votes) AS total_votes
FROM zomato
GROUP BY restaurant_name
ORDER BY total_votes DESC;

-- Q14) Which restaurants combine high ratings with high engagement?
SELECT
restaurant_name,
ROUND(AVG(restaurant_rating)::numeric, 2) AS avg_rating,
SUM(votes) AS total_votes
FROM zomato
GROUP BY restaurant_name
HAVING AVG(restaurant_rating) >= 4
AND SUM(votes) >= 1000
ORDER BY avg_rating DESC,
total_votes DESC;
