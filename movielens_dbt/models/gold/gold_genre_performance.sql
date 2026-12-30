{{ config(materialized='table', schema='gold') }}
SELECT g.genre, COUNT(DISTINCT g.movie_id) AS films,
       COUNT(r.rating) AS rating_count, ROUND(AVG(r.rating)::numeric,2) AS avg_rating
FROM {{ ref('silver_movie_genres') }} g
LEFT JOIN {{ ref('silver_ratings_clean') }} r ON g.movie_id = r.movie_id
GROUP BY 1
ORDER BY rating_count DESC
