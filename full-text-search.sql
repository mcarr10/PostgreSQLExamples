-- Full-text search for the DVD rental sample database.
-- The film table's description column contains the searchable text.

CREATE INDEX film_description_full_text_idx
    ON film
    USING GIN (to_tsvector('english', description));

-- Search for films whose descriptions contain the words "king" and "comedy".
-- plainto_tsquery converts ordinary text into a tsquery and applies English
-- stemming, so related word forms can match as well.
WITH search AS (
    SELECT plainto_tsquery('english', 'king comedy') AS query
)
SELECT
    film_id,
    title,
    ts_rank(to_tsvector('english', description), search.query) AS rank
FROM film
CROSS JOIN search
WHERE to_tsvector('english', description) @@ search.query
ORDER BY rank DESC, title;
