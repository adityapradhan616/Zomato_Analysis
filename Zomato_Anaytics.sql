Create database Zomato_Analytics;
use zomato_analytics;
select*from zomato_data;


#How are restaurants distributed across countries, cities and localities? Which markets are largest, and how does quality compare across them?
#Country

#1.Indian markets are largest

SELECT COUNTRY, COUNT(RestaurantID) AS TOTAL_RESTURANT, ROUND(AVG(Rating),2) AS RATING FROM ZOMATO_data GROUP BY COUNTRY ORDER BY COUNT(RestaurantID) DESC Limit 1;

Use zomato_analytics;


#2.For Quality Check out table 

SELECT COUNTRY, COUNT(RestaurantID) AS TOTAL_RESTURANT, ROUND(AVG(Rating),2) AS RATING FROM ZOMATO_data GROUP BY COUNTRY;



#City
#3.New Delhi markets are largest

SELECT CITY, COUNT(RestaurantID) AS TOTAL_RESURANT, ROUND(AVG(Rating),2) AS RATING FROM ZOMATO_data GROUP BY CITY ORDER BY TOTAL_RESURANT DESC Limit 1;



#4.For Quality Check out table 

SELECT CITY, COUNT(RestaurantID) AS TOTAL_RESURANT, ROUND(AVG(Rating),2) AS RATING FROM ZOMATO_data GROUP BY CITY ORDER BY TOTAL_RESURANT DESC limit 15;
 
 
 
 
#Locality
#5.Connaught Place markets are largest

SELECT LOCALITY, COUNT(RestaurantID) AS TOTAL_RESURANT, ROUND(AVG(Rating),2) AS RATING FROM ZOMATO_data GROUP BY LOCALITY ORDER BY TOTAL_RESURANT DESC Limit 1;



#6.For Quality Check out table 
SELECT LOCALITY, COUNT(RestaurantID) AS TOTAL_RESURANT, ROUND(AVG(Rating),2) AS RATING FROM ZOMATO_data GROUP BY LOCALITY ORDER BY TOTAL_RESURANT DESC;




-- 7. PRICE RANGE VS RATINGS

SELECT Price_range, COUNT(*) AS Total_Restaurants, ROUND(AVG(Rating), 2) AS Average_Rating FROM zomato_data WHERE Rating BETWEEN 1 AND 5 GROUP BY Price_range ORDER BY Price_range
ASC;





-- 8. PRICE RANGE VS VOTES

SELECT Price_range, COUNT(*) AS Total_Restaurants, SUM(Votes) AS Total_Votes, ROUND(AVG(Votes), 2) AS Average_Votes FROM zomato_data GROUP BY Price_range ORDER BY Price_range ASC;





-- 9. COST FOR TWO VS RATINGS

SELECT
CASE WHEN Average_Cost_for_two BETWEEN 1 AND 1000 THEN '1-1000'
WHEN Average_Cost_for_two BETWEEN 1001 AND 2000 THEN '1001-2000'
WHEN Average_Cost_for_two BETWEEN 2001 AND 3000 THEN '2001-3000'
WHEN Average_Cost_for_two BETWEEN 3001 AND 4000 THEN '3001-4000'
ELSE 'Above 4000'
END AS Cost_Group, COUNT(*) AS Total_Restaurants, ROUND(AVG(Average_Cost_for_two), 2) AS Average_Cost, ROUND(AVG(Rating), 2) AS Average_Rating
FROM zomato_data
WHERE Average_Cost_for_two > 0
AND Rating BETWEEN 1 AND 5
AND Currency = 'Indian Rupees(Rs.)'
GROUP BY Cost_Group
ORDER BY MIN(Average_Cost_for_two);


-- 10. COST FOR TWO VS VOTES

SELECT
CASE WHEN Average_Cost_for_two BETWEEN 1 AND 1000 THEN '1-1000'
WHEN Average_Cost_for_two BETWEEN 1001 AND 2000 THEN '1001-2000'
WHEN Average_Cost_for_two BETWEEN 2001 AND 3000 THEN '2001-3000'
WHEN Average_Cost_for_two BETWEEN 3001 AND 4000 THEN '3001-4000'
ELSE 'Above 4000'
END AS Cost_Group,
COUNT(*) AS Total_Restaurants, SUM(Votes) AS Total_Votes, ROUND(AVG(Votes), 2) AS Average_Votes FROM zomato_data WHERE Average_Cost_for_two > 0
AND Currency = 'Indian Rupees(Rs.)' GROUP BY Cost_Group ORDER BY MIN(Average_Cost_for_two);





-- 11. ARE EXPENSIVE RESTAURANTS ALWAYS BETTER RATED?

SELECT 
CASE WHEN Average_Cost_for_two <= 1000 THEN 'Budget'
WHEN Average_Cost_for_two <= 2000 THEN 'Mid-Range'
WHEN Average_Cost_for_two <= 3000 THEN 'Premium'
ELSE 'Luxury'
END AS Restaurant_Category,
COUNT(*) AS Total_Restaurants,
ROUND(AVG(Average_Cost_for_two), 2) AS Average_Cost,
ROUND(AVG(Rating), 2) AS Average_Rating,
ROUND(AVG(Votes), 2) AS Average_Votes
FROM zomato_data
WHERE Average_Cost_for_two > 0
AND Rating BETWEEN 1 AND 5 AND Currency = 'Indian Rupees(Rs.)' GROUP BY Restaurant_Category ORDER BY MIN(Average_Cost_for_two);




-- 12. OVERALL PRICING SUMMARY

SELECT
COUNT(*) AS Total_Restaurants, ROUND(AVG(Average_Cost_for_two), 2) AS Average_Cost, ROUND(AVG(Rating), 2) AS Average_Rating, ROUND(AVG(Votes), 2) AS Average_Votes,
MIN(Average_Cost_for_two) AS Minimum_Cost, MAX(Average_Cost_for_two) AS Maximum_Cost
FROM zomato_data WHERE Average_Cost_for_two > 0 AND Rating BETWEEN 1 AND 5 AND Currency = 'Indian Rupees(Rs.)';


-- 13. ONLINE DELIVERY VS RESTAURANT RATINGS

SELECT Has_Online_delivery, COUNT(*) AS Total_Restaurants, ROUND(AVG(Rating), 2) AS Average_Rating FROM zomato_data WHERE Rating BETWEEN 1 AND 5 GROUP BY Has_Online_delivery;



-- 14. ONLINE DELIVERY VS CUSTOMER VOTES

SELECT Has_Online_delivery, COUNT(*) AS Total_Restaurants, SUM(Votes) AS Total_Votes, ROUND(AVG(Votes), 2) AS Average_Votes FROM zomato_data GROUP BY Has_Online_delivery;



-- 15. TABLE BOOKING VS RESTAURANT RATINGS

SELECT Has_Table_booking, COUNT(*) AS Total_Restaurants, ROUND(AVG(Rating), 2) AS Average_Rating FROM zomato_data WHERE Rating BETWEEN 1 AND 5 GROUP BY Has_Table_booking;


-- 16. TABLE BOOKING VS CUSTOMER VOTES

SELECT Has_Table_booking, COUNT(*) AS Total_Restaurants, SUM(Votes) AS Total_Votes, ROUND(AVG(Votes), 2) AS Average_Votes FROM zomato_data GROUP BY Has_Table_booking;


-- 17. ONLINE DELIVERY AND TABLE BOOKING COMPARISON

SELECT Has_Online_delivery, Has_Table_booking, COUNT(*) AS Total_Restaurants, ROUND(AVG(Rating), 2) AS Average_Rating, ROUND(AVG(Votes), 2) AS Average_Votes FROM zomato_data
WHERE Rating BETWEEN 1 AND 5 GROUP BY Has_Online_delivery, Has_Table_booking ORDER BY Has_Online_delivery, Has_Table_booking;





-- 18. ONLINE DELIVERY VS RATINGS BY PRICE RANGE

SELECT Price_range, Has_Online_delivery, COUNT(*) AS Total_Restaurants, ROUND(AVG(Rating), 2) AS Average_Rating FROM zomato_data WHERE Rating BETWEEN 1 AND 5 GROUP BY 
Price_range, Has_Online_delivery ORDER BY Price_range, Has_Online_delivery;





-- 19. TABLE BOOKING VS RATINGS BY PRICE RANGE

SELECT Price_range, Has_Table_booking, COUNT(*) AS Total_Restaurants, ROUND(AVG(Rating), 2) AS Average_Rating
FROM zomato_data WHERE Rating BETWEEN 1 AND 5 GROUP BY Price_range, Has_Table_booking ORDER BY Price_range, Has_Table_booking;




-- 20. OVERALL SERVICE FEATURES SUMMARY

SELECT COUNT(*) AS Total_Restaurants,
SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1 ELSE 0 END)AS Online_Delivery_Restaurants, 
SUM(CASE WHEN Has_Table_booking = 'Yes' THEN 1 ELSE 0 END) AS Table_Booking_Restaurants,
ROUND(AVG(CASE WHEN Rating BETWEEN 1 AND 5 THEN Rating END), 2) AS Overall_Average_Rating FROM zomato_data;





-- 21: Calculate overall online delivery adoption

SELECT COUNT(*) AS total_restaurants, SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1
ELSE 0
END) AS restaurants_with_delivery, SUM(CASE WHEN Has_Online_delivery = 'No' THEN 1
ELSE 0
END) AS restaurants_without_delivery, ROUND(SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*), 2 ) AS delivery_adoption_percentage FROM zomato_Data;






-- 22: Find delivery opportunities by locality

SELECT City, Locality, COUNT(*) AS total_restaurants, ROUND(AVG(Rating), 2) AS average_rating, SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1
ELSE 0
END) AS delivery_restaurants, SUM(CASE
WHEN Has_Online_delivery = 'No' THEN 1
ELSE 0
END) AS non_delivery_restaurants, ROUND(SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1
ELSE 0 END) * 100.0 / COUNT(*), 2) AS delivery_adoption_percentage FROM zomato_Data GROUP BY City, Locality HAVING COUNT(*) >= 10 AND 
AVG(Rating) >= 3.5 AND SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)<(SELECT SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*) FROM zomato_Data)ORDER BY average_rating DESC, delivery_adoption_percentage ASC;
         
         
         
         
         
-- 23: Find delivery opportunities by cuisine

SELECT Cuisines, COUNT(*) AS total_restaurants, ROUND(AVG(Rating), 2) AS average_rating, SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1 
ELSE 0
END) AS delivery_restaurants, SUM(CASE WHEN Has_Online_delivery = 'No' THEN 1
ELSE 0
END) AS non_delivery_restaurants, ROUND(SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*), 2) AS delivery_adoption_percentage FROM zomato_Data GROUP BY Cuisines HAVING COUNT(*) >= 10
AND AVG(Rating) >= 3.5 AND SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*)
<(SELECT SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1
ELSE 0
END) * 100.0 / COUNT(*) FROM zomato_Data) ORDER BY average_rating DESC, delivery_adoption_percentage ASC;
         



         
-- 24: Find the top 10 locality opportunities

SELECT City, Locality, COUNT(*) AS total_restaurants, ROUND(AVG(Rating), 2) AS average_rating, ROUND(AVG(CASE WHEN Has_Online_delivery = 'Yes' THEN 1
ELSE 0
END) * 100, 2) AS delivery_adoption_percentage
FROM zomato_Data
GROUP BY City, Locality HAVING COUNT(*) >= 10 AND AVG(Rating) >= 3.5 ORDER BY delivery_adoption_percentage ASC, average_rating DESC LIMIT 10;






-- 25. Calculate the number of restaurants in each segment

SELECT CASE WHEN Rating < 3.0 THEN 'At-Risk'
WHEN Rating >= 4.0 AND Votes >= 100 AND Has_Online_delivery = 'Yes' THEN 'High-Performing'
ELSE 'Hidden-Potential'
END AS Restaurant_Segment,
COUNT(*) AS Total_Restaurants,
ROUND( COUNT(*) * 100.0 /
(SELECT COUNT(*) FROM zomato_Data), 2) AS Percentage_of_Restaurants
FROM zomato_Data
GROUP BY Restaurant_Segment
ORDER BY Total_Restaurants DESC;




-- 26. Analyse high-performing restaurants

SELECT City, Locality, Cuisines, COUNT(RestaurantID) AS total_restaurants, ROUND(AVG(Rating), 2) AS average_rating,
ROUND(AVG(Votes), 0) AS average_votes FROM zomato_Data WHERE Rating < 3.0 GROUP BY City, Locality, Cuisines ORDER BY average_rating ASC, total_restaurants DESC;
         
         
         
         
         
-- 27. Analyse hidden-potential restaurants

SELECT City, Locality, COUNT(RestaurantID) AS total_restaurants, ROUND(AVG(Rating), 2) AS average_rating, SUM(CASE WHEN Has_Online_delivery = 'No' THEN 1
ELSE 0
END) AS restaurants_without_delivery,
ROUND(AVG(Votes), 0) AS average_votes
FROM zomato_Data
WHERE
Rating >= 3.0
AND NOT (
Rating >= 4.0
AND Votes >= 100
AND Has_Online_delivery = 'Yes')
GROUP BY City, Locality
ORDER BY total_restaurants DESC; 

    




-- 28. Analyse high-performing restaurants

SELECT City, Locality, COUNT(RestaurantID) AS total_restaurants, ROUND(AVG(Rating), 2) AS average_rating, ROUND(AVG(Votes), 0) AS average_votes FROM zomato_Data
WHERE Rating >= 4.0 AND Votes >= 100 AND Has_Online_delivery = 'Yes' GROUP BY City, Locality ORDER BY total_restaurants DESC;





-- 29 .Most common Cuisines

SELECT Cuisines, COUNT(*) AS Restaurant_Count FROM Zomato_Data GROUP BY Cuisines ORDER BY Restaurant_Count DESC limit 10;



-- 30.Top 10 Highest rated cuisines

SELECT RestaurantName, Cuisines, City,Rating FROM Zomato_Data WHERE Rating = (SELECT MAX(Rating) FROM Zomato_Data) limit 10;



-- 31. Top 10 Lowest rated cuisines

SELECT RestaurantNameRating FROM Zomato_Data WHERE Rating = (SELECT MIN(Rating) FROM Zomato_Data ) limit 10;







































