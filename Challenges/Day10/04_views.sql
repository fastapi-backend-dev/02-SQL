-- Create a view called films_category that shows a list of the film titles including their title,
-- length and category name ordered descendingly by the length.

-- Filter the results to only the movies in the category 'Action' and 'Comedy'.
CREATE VIEW film_category_list
AS
SELECT title, length, name
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE name IN ('Action', 'Comedy')
ORDER BY length DESC;

SELECT * FROM film_category_list;