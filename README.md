# MovieLens Medallion Pipeline

ELT pipeline for the MovieLens ml-latest-small dataset (GroupLens):
9,742 movies and 100,836 ratings. Bronze ingestion in Python,
silver and gold transforms in dbt, PostgreSQL warehouse,
Airflow scheduling, 17 dbt tests.

## Dataset
Download from https://files.grouplens.org/datasets/movielens/ml-latest-small.zip
and place movies.csv, ratings.csv, tags.csv, links.csv in data/raw/.

## Run locally
1. Copy .env.example to .env and set POSTGRES_PASSWORD.
2. docker compose up -d postgres
3. DB_PASSWORD=$POSTGRES_PASSWORD python scripts/ingestion/ingest_bronze.py
4. cd movielens_dbt && dbt run --profiles-dir . && dbt test --profiles-dir .

Gold top movies require at least 25 ratings, about the top 10 percent
of films by rating count (median is 3), so one-rating films cannot top the list.
