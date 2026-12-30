{{ config(materialized='table', schema='silver') }}
SELECT
    "movieId" AS movie_id,
    TRIM(REGEXP_REPLACE(title, '\s*\(\d{4}\)\s*$', '')) AS title,
    NULLIF(SUBSTRING(title FROM '\((\d{4})\)\s*$'), '')::int AS release_year,
    genres
FROM bronze.movies
WHERE "movieId" IS NOT NULL
