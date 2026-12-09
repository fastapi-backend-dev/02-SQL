CREATE MATERIALIZED VIEW mv_film_category
AS
SELECT title, length, name
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE name IN ('Action', 'Comedy')
ORDER BY length DESC;



SELECT * FROM mv_film_category;


UPDATE film
SET length = 192
WHERE title = 'SATURN NAME';


REFRESH MATERIALIZED VIEW mv_film_category;