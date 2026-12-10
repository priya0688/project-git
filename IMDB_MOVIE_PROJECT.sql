-- (a) Get all data about movies
select * from movies;

-- (b) Get all data about directors
select * from directors;

-- (c) count how many movies are present in IMDB
select count(*) as total_movies from movies;

-- (d) find these 3 directors:james cameron, luc besson, john woo
select * from directors where name IN ('James Cameron', 'Luc Besson', 'John Woo');

-- (e) find directors with name starting with S.
select * from directors where name LIKE 'S%';

-- (f) count female directors
select count(*) AS female_directors from directors where gender = 'F';

-- (G) find the names of the first 10 women directors
select name from directors where gender = 'F' order by id limit 10;

-- (h) find the 3 most popular movies
select original_title, popularity from movies order by popularity DESC limit 3;

-- (i)find the 3 most bankable movies
select original_title, revenue from movies order by revenue DESC limit 3;

-- (j) highest average vate since january 1, 2000
select original_title, vote_average, release_date from movies where release_date>= '2000-01-01' order by vote_average DESC limit 1;

-- (K) movies directed by brenda chapman
SELECT m.original_title
FROM movies m
JOIN directors d
ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';

-- (L) Director who made the most movies
SELECT d.name, COUNT(m.id) AS total_movies
FROM directors d
JOIN movies m
ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_movies DESC
LIMIT 1;

-- (m) most bankable director
SELECT d.name, SUM(m.revenue) AS total_revenue
FROM directors d
JOIN movies m
ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_revenue DESC
LIMIT 1;