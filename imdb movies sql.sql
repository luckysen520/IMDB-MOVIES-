use project_movie_database;
show tables;
describe movies;
describe directors;
SELECT *
FROM movies
LIMIT 10;
SELECT *
FROM directors
LIMIT 10;
SELECT COUNT(*) AS movie_count
FROM movies;

SELECT COUNT(*) AS director_count
FROM directors;
SELECT *
FROM directors
WHERE Name IN ('James Cameron', 'Luc Besson', 'John Woo');
SELECT *
FROM directors
WHERE Name LIKE 'S%'
ORDER BY Name;
SELECT COUNT(*) AS female_director_count
FROM directors
WHERE Gender = 1;

SELECT Name
FROM directors
WHERE Gender = 1
ORDER BY Name
LIMIT 10;

SELECT Title, Popularity
FROM movies
ORDER BY Popularity DESC
LIMIT 3;

SELECT Title, Revenue
FROM movies
ORDER BY Revenue DESC
LIMIT 3;

SELECT `Title`, `Release Date`, `Vote Average`, `Vote Count`
FROM movies
WHERE `Release Date` >= '2000-01-01'
ORDER BY `Vote Average` DESC
LIMIT 1;

DESCRIBE movies;

SELECT title, release_date, vote_average, vote_count
FROM movies
WHERE STR_TO_DATE(release_date, '%Y-%m-%d') >= '2000-01-01'
ORDER BY vote_average DESC, vote_count DESC
LIMIT 1;

SELECT m.title, m.release_date
FROM movies AS m
JOIN directors AS d
    ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';

SELECT d.name, COUNT(m.id) AS movie_count
FROM directors AS d
JOIN movies AS m
    ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY movie_count DESC
LIMIT 1;

SELECT
    d.name,
    SUM(m.revenue) AS total_revenue
FROM directors AS d
JOIN movies AS m
    ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_revenue DESC
LIMIT 1;

SELECT * FROM movies;
SELECT * FROM directors;

SELECT m.title, d.name
FROM movies AS m
JOIN directors AS d
    ON m.director_id = d.id
LIMIT 10;

SELECT m.title, m.release_date
FROM movies AS m
JOIN directors AS d
    ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';

SELECT id, name
FROM directors
WHERE name LIKE '%Brenda%';

SELECT id, title, director_id
FROM movies
WHERE director_id = 4801;
	
SELECT m.title, m.director_id, d.name AS director_name
FROM movies AS m
LEFT JOIN directors AS d
    ON m.director_id = d.id
WHERE m.title LIKE '%Brave%';

-- No matching movie was found for Brenda Chapman in the supplied database

select * from movies;
select * from directors;








