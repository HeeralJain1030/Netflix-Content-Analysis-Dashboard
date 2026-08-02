CREATE DATABASE netflix_db;

USE netflix_db;
SELECT * FROM netflix LIMIT 10;

SELECT COUNT(*) AS total_titles
FROM netflix;

SELECT type, COUNT(*) AS total
FROM netflix
GROUP BY type;

SELECT country, COUNT(*) AS total_titles
FROM netflix
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;


SELECT rating, COUNT(*) AS total
FROM netflix
GROUP BY rating
ORDER BY total DESC;


SELECT title, release_year
FROM netflix
ORDER BY release_year DESC
LIMIT 10;


SELECT COUNT(*) AS total_movies
FROM netflix
WHERE type = 'Movie'
AND release_year > 2015;

SELECT COUNT(*) AS indian_content
FROM netflix
WHERE country = 'India';


SELECT AVG(release_year) AS average_release_year
FROM netflix;


SELECT title, release_year
FROM netflix
ORDER BY release_year ASC
LIMIT 10;


SELECT director, COUNT(*) AS total_titles
FROM netflix
WHERE director <> 'Unknown'
GROUP BY director
ORDER BY total_titles DESC
LIMIT 10;


SELECT title, duration
FROM netflix
WHERE type = 'Movie'
ORDER BY CAST(REPLACE(duration,' min','') AS UNSIGNED) DESC
LIMIT 1;


SELECT title, duration
FROM netflix
WHERE type = 'Movie'
ORDER BY CAST(REPLACE(duration,' min','') AS UNSIGNED)
LIMIT 1;


SELECT title, duration
FROM netflix
WHERE type = 'Movie'
ORDER BY CAST(REPLACE(duration,' min','') AS UNSIGNED)
LIMIT 1;


SELECT COUNT(DISTINCT rating) AS total_ratings
FROM netflix;


SELECT title
FROM netflix
WHERE title LIKE 'A%';


SELECT country, COUNT(*) AS total_titles
FROM netflix
WHERE country <> 'Unknown'
GROUP BY country
HAVING COUNT(*) > 100
ORDER BY total_titles DESC;


SELECT release_year, COUNT(*) AS total_titles
FROM netflix
GROUP BY release_year
ORDER BY release_year;

SELECT listed_in, COUNT(*) AS total_titles
FROM netflix
GROUP BY listed_in
ORDER BY total_titles DESC
LIMIT 10;


SELECT title, duration
FROM netflix
WHERE type = 'TV Show'
AND CAST(REPLACE(duration, ' Seasons', '') AS UNSIGNED) > 5;


SELECT COUNT(*) AS unknown_director_titles
FROM netflix
WHERE director = 'Unknown';


SELECT rating, type, COUNT(*) AS total_titles
FROM netflix
GROUP BY rating, type
ORDER BY rating;


SELECT cast, COUNT(*) AS total_titles
FROM netflix
WHERE cast <> 'Unknown'
GROUP BY cast
ORDER BY total_titles DESC
LIMIT 10;


SELECT type, COUNT(*) AS total_titles
FROM netflix
WHERE country = 'India'
GROUP BY type;


SELECT title, duration
FROM netflix
WHERE type = 'Movie'
AND CAST(REPLACE(duration,' min','') AS UNSIGNED) > 120;


SELECT title, release_year
FROM netflix
WHERE release_year BETWEEN 2018 AND 2021
ORDER BY release_year;

SELECT rating, COUNT(*) AS total_titles
FROM netflix
GROUP BY rating
ORDER BY total_titles DESC;