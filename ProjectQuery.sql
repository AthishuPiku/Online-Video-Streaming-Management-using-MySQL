-------------------------------------------------------ONLINE VIDEO STREAMING MANAGEMENT SYSTEM---------------------------------------------------------------------------



use prj;


CREATE TABLE Users (
    UserID INT PRIMARY KEY,
    Username VARCHAR(50) NOT NULL,
    Passwords VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Roles VARCHAR(20) NOT NULL
);

CREATE TABLE Genres (
    GenreID INT PRIMARY KEY,
    GenreName VARCHAR(50) NOT NULL
);

CREATE TABLE Videos (
    VideoID INT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Descriptions TEXT,
    Duration INT NOT NULL,
    UploadDate DATE NOT NULL,
    Category VARCHAR(50),
    Thumbnail VARCHAR(255),
    Views1 INT DEFAULT 0,
    Rating DECIMAL(3,2),
    GenreID INT FOREIGN KEY REFERENCES Genres(GenreID)
);


CREATE TABLE SubscriptionPlans (
    PlanID INT PRIMARY KEY,
    PlanName VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Features TEXT
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    UserID INT FOREIGN KEY REFERENCES Users(UserID),
    PlanID INT FOREIGN KEY REFERENCES SubscriptionPlans(PlanID),
    PaymentDate DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL
);

CREATE TABLE Comments (
    CommentID INT PRIMARY KEY,
    UserID INT FOREIGN KEY REFERENCES Users(UserID),
    VideoID INT FOREIGN KEY REFERENCES Videos(VideoID),
    CommentText TEXT,
    CommentDate DATE NOT NULL
);

CREATE TABLE Ratings (
    RatingID INT PRIMARY KEY,
    UserID INT FOREIGN KEY REFERENCES Users(UserID),
    VideoID INT FOREIGN KEY REFERENCES Videos(VideoID),
    RatingValue INT CHECK (RatingValue BETWEEN 1 AND 5)
);


INSERT INTO Users VALUES
    (1,'Walter', 'mypass123', 'heisenberg@gmail.com', 'Premium'),
    (2,'Jesse', 'iampinkman', 'abq@gmail.com', 'Free'),
    (3,'Mark', 'iamironman', 'zuck@gmail.com', 'Admin'),
	(4,'Ben', 'iambatman', 'affleck@gmail.com', 'Premium'),
	(5,'Henry', 'iamsuperman', 'cavill@gmail.com', 'Free'),
	(6,'Skyler', 'iamwoman', 'white@gmail.com', 'Basic'),
	(7,'Saul', 'iamgoodman', 'nobody@gmail.com', 'Free'),
	(8,'Nacho', 'iamtheman', 'libre@gmail.com', 'Premium'),
	(9,'Mike', 'iamhitman', 'ehrmantraut@gmail.com', 'Basic'),
	(10,'Hank', 'iamcopman', 'schrader@gmail.com', 'Free'),
	(11,'Tuco', 'iammiddleman', 'salamanca@gmail.com', 'Premium'),
	(12,'Hector', 'iamainman', 'donsalamanca@gmail.com', 'Premium');

INSERT INTO Genres VALUES
    (21,'Sports'),
    (22,'Animals'),
    (23,'Education'),
	(24,'Adventure'),
	(25,'Lifestyle'),
	(26,'Comedy'),
	(27,'Tutorials');

INSERT INTO Videos VALUES
    (101,'Ronaldo 2008 Goals Compilation', 'All Cristiano Ronaldo goals in 2008 compiled, sit back and enjoy', 10, '2014-10-20', 'Sports', 'ronaldo.jpg', 2000000, 5, 21),
    (102,'The Best Cat Videos', 'A compilation of funny and adorable cat videos.', 5, '2020-10-15', 'Animals', 'cat.jpg',157000, 4.6, 22),
    (103,'Full DSA course in Java', 'A beginners guide to learn DSA in Java.', 230, '2021-10-10', 'Education', 'java.jpg',280000, 4.8, 23),
	(104,'How to Make a Pizza', 'A step-by-step guide to making a delicious pizza.', 10, '2024-11-12', 'Cooking', 'pizza.jpg',500000,3.9, 27),
	(105,'UFC Top 10', 'UFC Top 10 Knockouts ', 5, '2024-11-11', 'Sports', 'ufc.jpg', 7800000, 4.7, 21),
	(106,'Learn to Play Guitar', 'A beginners guide to learning guitar', 30, '2024-11-10', 'Guiding', 'guitar.jpg', 300000, 4.0, 27),
	(107, 'Coding for Beginners', 'Learn the basics of programming.', 45, '2020-09-09', 'Technology', 'code.jpg', 490000, 4.2, 23),
	(108,'Travel Vlog: Bali', 'Explore the beautiful island of Bali.', 20, '2024-11-08', 'Travel', 'bali.jpg', 50000, 3.7, 24),
	(109,'DIY Home Decor', 'Creative ideas for home improvement.', 15, '2024-11-07', 'DIY', 'diy.jpg', 600000, 4.1, 25),
	(110,'Fitness Workout Routine', 'Get fit with this effective workout routine.', 30, '2024-11-06', 'Fitness', 'fitness.jpg', 70000, 4.3, 27),
	(111,'Healthy Recipes', 'Delicious and nutritious recipes for every taste.', 10, '2024-11-05', 'Food', 'food.jpg', 86000, 3.7, 27),
	(112,'Science Experiments for Kids', 'Fun and educational science experiments.', 15, '2024-11-04', 'Science', 'science.jpg', 98000, 4.7, 23),
	(113,'Learn a New Language', 'Language learning tips and tricks.', 20, '2024-11-03', 'Education', 'language.jpg', 10000, 3.9, 27),
	(114,'Gaming Highlights', 'The best gaming moments from your favorite games.', 10, '2024-11-02', 'Gaming', 'gaming.jpg', 110000, 4.7, 24),
	(115,'Meditation and Mindfulness', 'Relax and de-stress with meditation techniques.', 15, '2024-11-01', 'Wellness', 'meditation.jpg', 12000, 3.3, 25);


INSERT INTO SubscriptionPlans VALUES
	(203,'Free', 0.00, 'Ads, SD quality'),
    (201,'Basic', 9.99, 'Ad-free viewing, HD quality'),
    (202,'Premium', 14.99, 'Ad-free viewing, HD quality, offline downloads');

INSERT INTO Payments VALUES
	(305,1, 202, '2020-10-18', 14.99),
	(306,4, 202, '2023-10-18', 14.99),
	(307,6, 201, '2022-07-10', 9.99),
	(308,8, 202, '2020-10-18', 14.99),
	(309,9, 201, '2021-11-08', 9.99),
	(310,11, 202, '2020-10-18', 14.99),
	(311,12, 202, '2020-10-18', 14.99);

INSERT INTO Comments VALUES
    (401,1, 101, 'Greatest of All Time! CR7', '2023-08-21'),
    (402,2, 102, 'Cute cats!', '2023-09-16'),
	(403,7, 105, 'That was Brutal', '2023-08-21'),
	(404,7, 107, 'I will die coding', '2023-08-21'),
	(405,4, 110, 'Yeah buddy Lightweight', '2023-08-21'),
	(406,8, 112, 'Cool Experiments', '2023-08-21'),
	(407,5, 113, 'Hola Amigo', '2023-08-21'),
	(408,7, 115, 'That PUBG era', '2023-08-21');

INSERT INTO Ratings VALUES
	(511,9, 101, 5),
	(512,7, 101, 4.8),
	(513,10, 103, 4.0),
	(503,10, 109, 4.5),
	(504,1, 108, 3.9),
	(505,9, 107, 4.2),
	(506,6, 101, 3.0),
	(507,10, 106, 4.0),
	(508,2, 111, 3.2),
	(509,7, 111, 4.7),
	(510,4, 105, 4.1),
    (501,1, 101, 5),
    (502,2, 102, 4.6);

/*Query1 Retrieving all data from a table*/
SELECT * FROM Users;

/*Query2 Filtering data with WHERE*/
SELECT * FROM Videos WHERE Category = 'Sports';

/*Query3 Sorting data with ORDER BY*/
SELECT * FROM Videos ORDER BY Views1 DESC;

/*Query4 Limiting results with TOP*/
SELECT TOP 5 * FROM Comments;

/*Query5 Joining tables*/
SELECT U.Username, P.PaymentDate
FROM Users U
INNER JOIN Payments P ON U.UserID = P.UserID;

/*Query6 Using subqueries*/
SELECT Title, Views1 
FROM Videos 
WHERE Views1 = (
    SELECT MAX(Views1) 
    FROM Videos
);

/*Query7 Find all users who subscribed to the 'Premium' plan after 2020-01-01*/
SELECT * FROM Users
INNER JOIN Payments ON Users.UserID = Payments.UserID
INNER JOIN SubscriptionPlans ON Payments.PlanID = SubscriptionPlans.PlanID
WHERE SubscriptionPlans.PlanName = 'Premium' AND Payments.PaymentDate > '2020-01-01';


SELECT *from Payments



/*.............................................................................NEW Queries..............................................................*/

/*To get most popular genres*/
SELECT GenreName, COUNT(*) AS VideoCount
FROM Genres
INNER JOIN Videos ON Genres.GenreID = Videos.GenreID
GROUP BY GenreName
ORDER BY VideoCount DESC;


/*To get number of subscriptions of specific plans*/
SELECT PlanName, COUNT(*) AS Purchases
FROM SubscriptionPlans
INNER JOIN Payments ON SubscriptionPlans.PlanID = Payments.PlanID
GROUP BY PlanName
ORDER BY Purchases DESC;


/*To get total revenue generated from subscriptions*/
SELECT SUM(Amount) AS TotalRevenue
FROM Payments;


/*To get top 10 users based on comments*/
SELECT TOP 10 Username, COUNT(*) AS TotalComments
FROM Users
INNER JOIN Comments ON Users.UserID = Comments.UserID
GROUP BY Username
ORDER BY TotalComments DESC;


/*To get top 5 highly rated videos*/
SELECT TOP 5 Title, AVG(RatingValue) AS AverageRating
FROM Videos
INNER JOIN Ratings ON Videos.VideoID = Ratings.VideoID
GROUP BY Title
ORDER BY AverageRating DESC;


/*To get active users based on plans purchased*/
SELECT PlanName, COUNT(*) AS ActiveUsers
FROM SubscriptionPlans
INNER JOIN Payments ON SubscriptionPlans.PlanID = Payments.PlanID
INNER JOIN Users ON Payments.UserID = Users.UserID
GROUP BY PlanName;


/*To get top 10 most viewed videos*/
CREATE PROCEDURE GetTop10MostViewedVideos
AS
BEGIN
    SELECT TOP 10 Title, Views1
    FROM Videos
    ORDER BY Views1 DESC;
END;
EXEC GetTop10MostViewedVideos


/*To get names of Premium Users*/
CREATE PROCEDURE GetPremiumUsers
AS
BEGIN
    SELECT Username
    FROM Users
    INNER JOIN Payments ON Users.UserID = Payments.UserID
    INNER JOIN SubscriptionPlans ON Payments.PlanID = SubscriptionPlans.PlanID
    WHERE PlanName = 'Premium';
END;
EXEC GetPremiumUsers


/*To get most active users based on comments*/
CREATE PROCEDURE GetMostActiveUsers
AS
BEGIN
    SELECT TOP 10 Username, COUNT(*) AS TotalComments
    FROM Users
    INNER JOIN Comments ON Users.UserID = Comments.UserID
    GROUP BY Username
    ORDER BY TotalComments DESC;
END;
EXEC GetMostActiveUsers


/*Creating a Transaction for Updating Users based on Plan Purchases*/
CREATE PROCEDURE PlanPurchasing
    @UserID INT,
    @PlanID INT
AS
BEGIN
    BEGIN TRANSACTION;

    BEGIN TRY
        INSERT INTO Payments (PaymentID, UserID, PlanID, PaymentDate, Amount)
        VALUES (((SELECT PaymentID from Payments where @UserID=UserID)+10), @UserID, @PlanID, GETDATE(), 
                (SELECT Price FROM SubscriptionPlans WHERE PlanID = @PlanID));

        IF @PlanID = 202
        BEGIN
            UPDATE Users
            SET Roles = 'Premium'
            WHERE UserID = @UserID;
        END
        ELSE IF @PlanID = 201
        BEGIN
            UPDATE Users
            SET Roles = 'Basic'
            WHERE UserID = @UserID;
        END
        ELSE
		BEGIN
			UPDATE Users
			SET Roles = 'Free'
			WHERE UserID=@UserID
		END
        COMMIT TRANSACTION;
        PRINT 'Transaction committed successfully.';
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT 'Transaction rolled back due to error: ' + ERROR_MESSAGE();
    END CATCH;
END;

EXEC PlanPurchasing @UserID =6, @PlanID = 202

select * from Payments
select * from Users


/*Function to get Average Video Rating*/
CREATE FUNCTION CalculateAverageVideoRating (@VideoID INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @AvgRating DECIMAL(10,2);

    SELECT @AvgRating = AVG(RatingValue)
    FROM Ratings
    WHERE VideoID = @VideoID;

    RETURN @AvgRating;
END;

DECLARE @VideoID INT = 101; 
DECLARE @AverageRating DECIMAL(10,2);

SET @AverageRating = dbo.CalculateAverageVideoRating(@VideoID);

PRINT 'The average rating for video ' + CAST(@VideoID AS VARCHAR) + ' is: ' + CAST(@AverageRating AS VARCHAR);