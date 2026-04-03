CREATE DATABASE Sujal_assignment03;

Use Sujal_assignment03;

--- Import Flat file and change datatype for RestaurantName to varchar(500) just as for Assignment 2

select * from Jomato;

--Tasks to be performed:

--1. Create a stored procedure to display the restaurant name, type and cuisine where the table booking is not zero.

CREATE PROCEDURE GetRestaurantsWithTableBooking
AS
BEGIN
    SELECT RestaurantName, RestaurantType, CuisinesType
    FROM Jomato
    WHERE TableBooking = 1;
END;

EXEC GetRestaurantsWithTableBooking;

--2. Create a transaction and update the cuisine type ‘Cafe’ to ‘Cafeteria’. Check the result and rollback it.

BEGIN TRANSACTION;

UPDATE Jomato
SET CuisinesType = 'Cafeteria'
WHERE CuisinesType = 'Cafe';

SELECT * FROM Jomato WHERE CuisinesType = 'Cafeteria';

ROLLBACK;


--3. Generate a row number column and find the top 5 areas with the highest rating of restaurants.

WITH RankedAreas AS (
    SELECT Area, AVG(Rating) AS AvgRating, ROW_NUMBER() OVER (ORDER BY AVG(Rating) DESC) AS Rank FROM Jomato
    GROUP BY Area
)
SELECT * FROM RankedAreas WHERE Rank <= 5;

--4. Use the while loop to display the 1 to 50.

DECLARE @counter INT = 1;

WHILE @counter <= 50
BEGIN
    PRINT @counter;
    SET @counter = @counter + 1;
END;

--5. Write a query to Create a Top rating view to store the generated top 5 highest rating of restaurants.

CREATE VIEW TopRatedRestaurants AS
SELECT TOP 5 RestaurantName, RestaurantType, Rating, CuisinesType
FROM Jomato
ORDER BY Rating DESC;

SELECT * FROM TopRatedRestaurants;

--6. Create a trigger that give an message whenever a new record is inserted.

CREATE TRIGGER trg_AfterInsert
ON Jomato
AFTER INSERT
AS
BEGIN
    PRINT 'New restaurant record has been added!';
END;

INSERT INTO Jomato VALUES (9999, 'New Cafe', 'Cafe', 4.5, 200, 800, 1, 0, 'Cafe', 'MG Road', 'MG Road, Bangalore', 30);

