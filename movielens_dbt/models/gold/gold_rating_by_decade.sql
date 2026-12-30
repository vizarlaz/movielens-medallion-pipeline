{{ config(materialized='table', schema='gold') }}
SELECT (m.release_year/10)*10 AS decade, COUNT(DISTINCT m.movie_id) AS films,
       COUNT(*) AS rating_count, ROUND(AVG(r.rating)::numeric,2) AS avg_rating
FROM {{ ref('silver_ratings_clean') }} r
JOIN {{ ref('silver_movies_clean') }} m ON r.movie_id = m.movie_id
WHERE m.release_year IS NOT NULL
GROUP BY 1
ORDER BY 1
