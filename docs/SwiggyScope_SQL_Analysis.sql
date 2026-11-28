CREATE DATABASE swiggy_analysis;
USE swiggy_analysis;

SELECT COUNT(*) AS total_records
FROM swiggy_cleaned;

DESCRIBE swiggy_cleaned;

##Query 1: Restaurant count by city
SELECT
    City,
    COUNT(*) AS Total_Restaurants
FROM swiggy_cleaned
GROUP BY City
ORDER BY Total_Restaurants DESC;

##Query 2: Average restaurant price by city
SELECT
    City,
    ROUND(AVG(Price), 2) AS Average_Price
FROM swiggy_cleaned
GROUP BY City
ORDER BY Average_Price DESC;

##Query 3: Highest-rated restaurants
SELECT
    Restaurant,
    City,
    `Avg ratings`,
    Price
FROM swiggy_cleaned
WHERE `Avg ratings` IS NOT NULL
ORDER BY `Avg ratings` DESC
LIMIT 10;

##Query 4: Average delivery time by city
SELECT
    City,
    ROUND(AVG(`Delivery time`), 2) AS Avg_Delivery_Time
FROM swiggy_cleaned
GROUP BY City
ORDER BY Avg_Delivery_Time;

##Analyse customer ratings
SELECT
    Restaurant,
    City,
    `Avg ratings`,
    `Total ratings`,
    Price
FROM swiggy_cleaned
WHERE `Avg ratings` >= 4.5
AND `Total ratings` >= 100
ORDER BY
    'Avg ratings' DESC,
    `Total ratings` DESC
LIMIT 20;

##analyse restaurant pricing categories
SELECT
    CASE
        WHEN Price < 200 THEN 'Budget'
        WHEN Price BETWEEN 200 AND 500 THEN 'Mid-Range'
        WHEN Price BETWEEN 501 AND 1000 THEN 'Premium'
        ELSE 'Luxury'
    END AS Price_Category,
    COUNT(*) AS Restaurant_Count,
    ROUND(AVG(`Avg ratings`), 2) AS Average_Rating
FROM swiggy_cleaned
GROUP BY Price_Category
ORDER BY Restaurant_Count DESC;

SELECT
    Restaurant,
    City,
    `Avg ratings`,
    `Total ratings`,
    Price
FROM swiggy_cleaned
WHERE `Avg ratings` >= 4.5
AND `Total ratings` >= 100
ORDER BY
    CAST(`Avg ratings` AS DECIMAL(3,2)) DESC,
    `Total ratings` DESC
LIMIT 20;

##analyse which food types are most common.
SELECT
    `Food type`,
    COUNT(*) AS Restaurant_Count
FROM swiggy_cleaned
WHERE `Food type` IS NOT NULL
GROUP BY `Food type`
ORDER BY Restaurant_Count DESC
LIMIT 15;


##Next analysis: Which food types are popular in each city?
SELECT
    City,
    `Food type`,
    COUNT(*) AS Restaurant_Count
FROM swiggy_cleaned
WHERE `Food type` IS NOT NULL
GROUP BY
    City,
    `Food type`
ORDER BY
    City,
    Restaurant_Count DESC;
    
    
WITH Food_Ranking AS (
    SELECT
        City,
        `Food type`,
        COUNT(*) AS Restaurant_Count,
        ROW_NUMBER() OVER (
            PARTITION BY City
            ORDER BY COUNT(*) DESC
        ) AS Food_Rank
    FROM swiggy_cleaned
    WHERE `Food type` IS NOT NULL
    GROUP BY City, `Food type`
)
SELECT
    City,
    `Food type`,
    Restaurant_Count,
    Food_Rank
FROM Food_Ranking
WHERE Food_Rank <= 3
ORDER BY City, Food_Rank;



##Which food types have the highest average ratings?
SELECT
    `Food type`,
    COUNT(*) AS Restaurant_Count,
    ROUND(AVG(`Avg ratings`), 2) AS Average_Rating,
    ROUND(AVG(Price), 2) AS Average_Price
FROM swiggy_cleaned
WHERE `Avg ratings` IS NOT NULL
GROUP BY `Food type`
HAVING COUNT(*) >= 30
ORDER BY Average_Rating DESC;

##Find the most popular food categories
SELECT
    `Food type`,
    COUNT(*) AS Restaurant_Count,
    SUM(`Total ratings`) AS Total_Customer_Ratings,
    ROUND(AVG(`Avg ratings`), 2) AS Average_Rating
FROM swiggy_cleaned
WHERE `Avg ratings` IS NOT NULL
GROUP BY `Food type`
HAVING COUNT(*) >= 30
ORDER BY Total_Customer_Ratings DESC
LIMIT 15;

#Which cities have the best-rated restaurants?
SELECT
    City,
    COUNT(*) AS Restaurant_Count,
    ROUND(AVG(`Avg ratings`), 2) AS Average_Rating,
    SUM(`Total ratings`) AS Total_Customer_Ratings,
    ROUND(AVG(Price), 2) AS Average_Price
FROM swiggy_cleaned
WHERE `Avg ratings` IS NOT NULL
GROUP BY City
HAVING COUNT(*) >= 100
ORDER BY Average_Rating DESC;

#Which localities have the most restaurants?
SELECT
    City,
    Area,
    COUNT(*) AS Restaurant_Count,
    ROUND(AVG(`Avg ratings`), 2) AS Average_Rating,
    ROUND(AVG(Price), 2) AS Average_Price
FROM swiggy_cleaned
WHERE `Avg ratings` IS NOT NULL
GROUP BY City, Area
HAVING COUNT(*) >= 10
ORDER BY Restaurant_Count DESC
LIMIT 20;

#Delivery time by locality
SELECT
    City,
    Area,
    COUNT(*) AS Restaurant_Count,
    ROUND(AVG(`Delivery time`), 2) AS Average_Delivery_Time,
    ROUND(AVG(`Avg ratings`), 2) AS Average_Rating
FROM swiggy_cleaned
WHERE `Delivery time` IS NOT NULL
GROUP BY City, Area
HAVING COUNT(*) >= 10
ORDER BY Average_Delivery_Time ASC
LIMIT 20;

#Find highly rated restaurants with substantial rating volume
SELECT
    Restaurant,
    City,
    Area,
    `Avg ratings`,
    `Total ratings`,
    Price,
    `Delivery time`
FROM swiggy_cleaned
WHERE `Avg ratings` >= 4.0
  AND `Total ratings` >= 500
ORDER BY
    `Avg ratings` DESC,
    `Total ratings` DESC
LIMIT 20;

#Find the best combination of rating and delivery time
SELECT
    Restaurant,
    City,
    Area,
    `Avg ratings`,
    `Total ratings`,
    Price,
    `Delivery time`
FROM swiggy_cleaned
WHERE `Avg ratings` >= 4.5
  AND `Total ratings` >= 500
  AND `Delivery time` <= 45
ORDER BY
    `Avg ratings` DESC,
    `Delivery time` ASC,
    `Total ratings` DESC
LIMIT 20;

##Top 3 restaurants in every city
WITH Ranked_Restaurants AS (
    SELECT
        Restaurant,
        City,
        Area,
        `Avg ratings`,
        `Total ratings`,
        Price,
        `Delivery time`,

        ROW_NUMBER() OVER (
            PARTITION BY City
            ORDER BY
                `Avg ratings` DESC,
                `Total ratings` DESC,
                `Delivery time` ASC
        ) AS City_Rank

    FROM swiggy_cleaned

    WHERE `Avg ratings` >= 4.5
      AND `Total ratings` >= 500
      AND `Delivery time` <= 45
)

SELECT *
FROM Ranked_Restaurants
WHERE City_Rank <= 3
ORDER BY City, City_Rank;
