INSERT INTO songs (song_name, genre, price, release_date)
VALUES
    ('Bohemian Rhapsody', 'Rock', 1.99, '1975-10-31'),
    ('Blinding Lights', 'Pop', 1.29, '2019-11-29'),
    ('Shape of You', 'Pop', 1.29, '2017-01-06'),
    ('Hotel California', 'Rock', 1.49, '1976-12-08'),
    ('Billie Jean', 'Pop', 1.29, '1982-11-30'),
    ('Stairway to Heaven', 'Rock', 1.49, '1971-11-08'),
    ('Uptown Funk', 'Funk', 1.29, '2014-11-10'),
    ('Thriller', 'Pop', 1.29, '1982-10-02'),
    ('Sweet Child O Mine', 'Rock', 1.49, '1987-08-17'),
    ('Lose Yourself', 'Hip-Hop', 1.29, '2002-10-28');



SELECT * FROM songs;


DELETE FROM songs
WHERE genre IN ('Funk', 'Hip-Hop')
RETURNING *;