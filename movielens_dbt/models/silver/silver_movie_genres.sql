{{ config(materialized='table', schema='silver') }}
SELECT movie_id, TRIM(g) AS genre
FROM {{ ref('silver_movies_clean') }},
     UNNEST(STRING_TO_ARRAY(genres, '|')) AS g
WHERE TRIM(g) <> '(no genres listed)'
