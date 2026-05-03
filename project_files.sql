-- SQL Mini Project 10/10
-- SQL Mentor User Performance

-- DROP TABLE user_submissions; 

CREATE TABLE user_submissions (
    id SERIAL PRIMARY KEY,
    user_id BIGINT,
    question_id INT,
    points INT,
    submitted_at TIMESTAMP WITH TIME ZONE,
    username VARCHAR(50)
);

SELECT * FROM user_submissions;






--Q1. List All Distinct Users and Their Stats
--Q2. Calculate the Daily Average Points for Each User
--Q3. Find the Top 3 Users with the Most Correct Submissions for Each Day
--Q4. Find the Top 5 Users with the Highest Number of Incorrect Submissions
--Q5. Find the Top 10 Performers for Each Week.










--Q1. List All Distinct Users and Their Stats
SELECT 
    username,
    COUNT(id) AS total_submissions,
    SUM(points) AS points_earned
FROM user_submissions
GROUP BY username
ORDER BY total_submissions DESC;


--Q2: Calculate the Daily Average Points for Each User
SELECT 
    -- EXTRACT (DAY FROM submitted_at) as day
    TO_CHAR(submitted_at, 'DD-MM') AS day,
    username,
    AVG(points) AS daily_avg_points
FROM user_submissions
GROUP BY 1, 2
ORDER BY username;


--Q3: Find the Top 3 Users with the Most Correct Submissions for Each Day
-- each day
-- most correct submission

SELECT * FROM user_submissions; 
WITH daily_submissions AS
(
SELECT 
    -- EXTRACT (DAY FROM submitted_at) as day
    TO_CHAR(submitted_at, 'DD-MM') AS daily,
    username,
    SUM (CASE 
	WHEN points > 0 THEN 1 ELSE 0
	END) as correct_submissions
FROM user_submissions
GROUP BY 1, 2
)

SELECT 

     daily,
	 username,
	 correct_submissions,
	 DENSE_RANK() OVER(PARTITION BY daily ORDER BY correct_submissions DESC) as rank
	 FROM daily_submissions





--Q4. Find the Top 5 Users with the Highest Number of Incorrect Submissions

SELECT 
 
    username,
    SUM (CASE 
	WHEN points < 0 THEN 1 ELSE 0
	END) as incorrect_submissions,
	 SUM (CASE 
	WHEN points > 0 THEN 1 ELSE 0
	END) as correct_submissions,
	SUM(points) as points_earned
FROM user_submissions
GROUP BY 1
ORDER BY incorrect_submissions DESC
LIMIT 5



--Q5. Find the Top 10 Performers for Each Week.
SELECT *  
FROM (
    SELECT 
        EXTRACT(WEEK FROM submitted_at) AS week_no,
        username,
        SUM(points) AS total_points_earned,
        DENSE_RANK() OVER(PARTITION BY EXTRACT(WEEK FROM submitted_at) ORDER BY SUM(points) DESC) AS rank
    FROM user_submissions
    GROUP BY 1, 2
    ORDER BY week_no, total_points_earned DESC
)
WHERE rank <= 10;





-- Q.1 List all distinct users and their stats (return user_name, total_submissions, points earned)
-- Q.2 Calculate the daily average points for each user.
-- Q.3 Find the top 3 users with the most positive submissions for each day.
-- Q.4 Find the top 5 users with the highest number of incorrect submissions.
-- Q.5 Find the top 10 performers for each week.


-- Please note for each questions return current stats for the users
-- user_name, total points earned, correct submissions, incorrect submissions no


-- -------------------
-- My Solutions
-- -------------------

-- Q.1 List all distinct users and their stats (return user_name, total_submissions, points earned)

-- SELECT 
-- 	COUNT(DISTINCT username)
-- FROM user_submissions


SELECT 
	username,
	COUNT(id) as total_submissions,
	SUM(points) as points_earned
FROM user_submissions
GROUP BY username
ORDER BY total_submissions DESC


-- -- Q.2 Calculate the daily average points for each user.
-- each day
-- each user and their daily avg points
-- group by day and user

SELECT * FROM user_submissions;

SELECT 
	-- EXTRACT(DAY FROM submitted_at) as day,
	TO_CHAR(submitted_at, 'DD-MM') as day,
	username,
	AVG(points) as daily_avg_points
FROM user_submissions
GROUP BY 1, 2
ORDER BY username;


-- Q.3 Find the top 3 users with the most correct submissions for each day.

-- each day
-- most correct submissions


SELECT * FROM user_submissions;



WITH daily_submissions
AS
(
	SELECT 
		-- EXTRACT(DAY FROM submitted_at) as day,
		TO_CHAR(submitted_at, 'DD-MM') as daily,
		username,
		SUM(CASE 
			WHEN points > 0 THEN 1 ELSE 0
		END) as correct_submissions
	FROM user_submissions
	GROUP BY 1, 2
),
users_rank
as
(SELECT 
	daily,
	username,
	correct_submissions,
	DENSE_RANK() OVER(PARTITION BY daily ORDER BY correct_submissions DESC) as rank
FROM daily_submissions
)

SELECT 
	daily,
	username,
	correct_submissions
FROM users_rank
WHERE rank <= 3;

-- Q.4 Find the top 5 users with the highest number of incorrect submissions.

SELECT 
	username,
	SUM(CASE 
		WHEN points < 0 THEN 1 ELSE 0
	END) as incorrect_submissions,
	SUM(CASE 
			WHEN points > 0 THEN 1 ELSE 0
		END) as correct_submissions,
	SUM(CASE 
		WHEN points < 0 THEN points ELSE 0
	END) as incorrect_submissions_points,
	SUM(CASE 
			WHEN points > 0 THEN points ELSE 0
		END) as correct_submissions_points_earned,
	SUM(points) as points_earned
FROM user_submissions
GROUP BY 1
ORDER BY incorrect_submissions DESC


-- Q.5 Find the top 10 performers for each week.


SELECT *  
FROM
(
	SELECT 
		-- WEEK()
		EXTRACT(WEEK FROM submitted_at) as week_no,
		username,
		SUM(points) as total_points_earned,
		DENSE_RANK() OVER(PARTITION BY EXTRACT(WEEK FROM submitted_at) ORDER BY SUM(points) DESC) as rank
	FROM user_submissions
	GROUP BY 1, 2
	ORDER BY week_no, total_points_earned DESC
)
WHERE rank <= 10



