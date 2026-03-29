USE movies;
-- add sql queries under the appropriate comment

-- exercise 1
SELECT f.title, l.name AS language
FROM film f
JOIN language l ON f.language_id = l.language_id
ORDER BY f.title;
-- exercise 2
SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
WHERE fa.film_id = 806;
-- exercise 3
SELECT f.title, c.name AS category, f.rating
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
ORDER BY c.name, f.title;
-- exercise 4
SELECT 
    c.name AS category,
    f.title,
    CONCAT(a.first_name, ' ', a.last_name) AS actor_name
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
JOIN film_actor fa ON f.film_id = fa.film_id
JOIN actor a ON fa.actor_id = a.actor_id
ORDER BY c.name, f.title, a.last_name;
-- exercise 5
SELECT 
    a.first_name,
    a.last_name,
    COUNT(fa.film_id) AS film_count
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY film_count DESC;
-- exercise 6
CREATE VIEW film_titles_ratings_Assignment9_JM AS
SELECT title, rating
FROM film;
-- don't forget to answer question 7 in the read me file
Horizantal 