CREATE DATABASE Sujal_assignment02;

Use Sujal_assignment02

-- Import flat File and change RestaurantName datatype to varchar(500) otherwise it will throw error for insertion line 1076 because it contains name as ???ed??ed???ed something.

select * from Jomato;

--Tasks to be performed:

--1. Create a user-defined functions to stuff the Chicken into ‘Quick Bites’. Eg: ‘Quick Chicken Bites’.

CREATE FUNCTION dbo.StuffChicken (@RestaurantType VARCHAR(512))
RETURNS VARCHAR(512)
AS
BEGIN
    RETURN CASE 
        WHEN @RestaurantType LIKE '%Quick Bites%' 
        THEN REPLACE(@RestaurantType, 'Quick Bites', 'Quick Chicken Bites')
        ELSE @RestaurantType
    END
END;

SELECT 
    RestaurantName, 
    RestaurantType, 
    dbo.StuffChicken(RestaurantType) AS ModifiedRestaurantType
FROM Jomato;

--2. Use the function to display the restaurant name and cuisine type which has the maximum number of rating.

SELECT TOP 1 RestaurantName, CuisinesType, No_of_Rating
FROM Jomato
ORDER BY No_of_Rating DESC;

--3. Create a Rating Status column to display the rating as ‘Excellent’ if it has more the 4 start rating, ‘Good’ if it has above 3.5 and below 5 star rating, ‘Average’ if it is above 3 and below 3.5 and ‘Bad’ if it is below 3 star rating.

SELECT 
    RestaurantName,
    Rating,
    CASE 
        WHEN Rating > 4 THEN 'Excellent'
        WHEN Rating > 3.5 AND Rating <= 4 THEN 'Good'
        WHEN Rating > 3 AND Rating <= 3.5 THEN 'Average'
        ELSE 'Bad'
    END AS RatingStatus
FROM Jomato;

--4. Find the Ceil, floor and absolute values of the rating column and display the current date and separately display the year, month_name and day.

SELECT 
    RestaurantName,
    Rating,
    CEILING(Rating) AS CeilValue,
    FLOOR(Rating) AS FloorValue,
    ABS(Rating) AS AbsoluteValue,
    GETDATE() AS CurrentDate,
    YEAR(GETDATE()) AS CurrentYear,
    MONTH(GETDATE()) AS CurrentMonth,
    DATENAME(MONTH, GETDATE()) AS MonthName,
    DAY(GETDATE()) AS CurrentDay
FROM Jomato;

--5. Display the restaurant type and total average cost using rollup.

SELECT 
    RestaurantType, 
    SUM(AverageCost) AS TotalAverageCost
FROM Jomato
GROUP BY ROLLUP(RestaurantType);
