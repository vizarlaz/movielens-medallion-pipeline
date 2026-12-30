{{ config(materialized='table', schema='gold') }}
SELECT user_id, COUNT(*) AS rating_count,
       ROUND(AVG(rating)::numeric,2) AS avg_rating_given,
       MIN(rated_at) AS first_rating_at, MAX(rated_at) AS last_rating_at
FROM {{ ref('silver_ratings_clean') }}
GROUP BY 1
ORDER BY rating_count DESC
