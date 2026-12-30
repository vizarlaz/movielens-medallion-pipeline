import os, uuid
from datetime import datetime
import pandas as pd
from sqlalchemy import create_engine, text

TABLES = {"movies": "movies.csv", "ratings": "ratings.csv",
          "tags": "tags.csv", "links": "links.csv"}
RAW_PATH = os.getenv("RAW_PATH", "data/raw/")
url = (f"postgresql+psycopg2://{os.getenv('DB_USER','airflow')}:"
       f"{os.environ['DB_PASSWORD']}@{os.getenv('DB_HOST','localhost')}:"
       f"{os.getenv('DB_PORT','5434')}/{os.getenv('DB_NAME','movielens_dw')}")
engine = create_engine(url)
with engine.begin() as c:
    for s in ("bronze", "silver", "gold"):
        c.execute(text(f"CREATE SCHEMA IF NOT EXISTS {s}"))
for table, fname in TABLES.items():
    df = pd.read_csv(RAW_PATH + fname)
    df["ingestion_time"] = datetime.now()
    df["source_file"] = fname
    df["batch_id"] = str(uuid.uuid4())
    df.to_sql(table, engine, schema="bronze", if_exists="replace", index=False, method="multi")
    print(table, len(df), "rows ingested")
