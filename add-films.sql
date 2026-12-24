-- Add sample film records to the DVD rental database.
-- Run with: psql -d dvdrental -f add-films.sql
-- Override the default count of 10 with:
--   psql -d dvdrental -v record_count=25 -f add-films.sql

\if :{?record_count}
\else
\set record_count 10
\endif

INSERT INTO film (title, description, language_id)
SELECT
    'Sample Film ' || series.number,
    'Generated sample film record ' || series.number || '.',
    (
        SELECT language_id
        FROM language
        WHERE name = 'English'
        ORDER BY language_id
        LIMIT 1
    )
FROM generate_series(1, :'record_count'::integer) AS series(number)
RETURNING film_id, title;
