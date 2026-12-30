{{ config(materialized='table', schema='gold') }}
SELECT m.movie_id, m.title, m.release_year,
       COUNT(*) AS rating_count, ROUND(AVG(r.rating)::numeric,2) AS avg_rating
FROM {{ ref('silver_ratings_clean') }} r
JOIN {{ ref('silver_movies_clean') }} m ON r.movie_id = m.movie_id
GROUP BY 1,2,3
HAVING COUNT(*) >= 25
ORDER BY avg_rating DESC, rating_count DESC
