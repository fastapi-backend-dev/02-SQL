-- Create a table called songs with the following columns:
-- 1. During creation add the DEFAULT 'Not defined' to the genre.
-- 2. Add the not null constraint to the song_name column
-- 3. Add the constraint with default name to ensure the price is at least 1.99.
-- 4. Add the constraint date_check to ensure the release date is between today and
-- 01-01-1950.

-- 5. Try to insert a row like this:
-- 6. Modify the constraint to be able to have 0.99 allowed as the lowest possible price.
-- 7. Try again to insert the row.

CREATE TABLE songs
(
	song_id SERIAL PRIMARY KEY,
	song_name VARCHAR(30) NOT NULL,
	genre VARCHAR(30) DEFAULT 'Not defined',
	price NUMERIC(4, 2) CHECK (price >= 1.99),
	release_date DATE CONSTRAINT date_check CHECK (release_date BETWEEN '1950-01-01' AND CURRENT_DATE)
);

INSERT INTO songs (song_name, price, release_date)
VALUES ('SQL Song', 0.99, '2022-01-07');

ALTER TABLE songs
DROP CONSTRAINT songs_price_check,
ADD CONSTRAINT songs_price_check CHECK (price >= 0.99);