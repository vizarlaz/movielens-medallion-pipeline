{{ config(materialized='table', schema='silver') }}
SELECT
    "userId" AS user_id,
    "movieId" AS movie_id,
    rating,
    TO_TIMESTAMP(timestamp) AS rated_at
FROM bronze.ratings
WHERE "userId" IS NOT NULL AND "movieId" IS NOT NULL
  AND rating BETWEEN 0.5 AND 5.0
