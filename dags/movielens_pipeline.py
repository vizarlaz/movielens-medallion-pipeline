from datetime import datetime
from airflow import DAG
from airflow.providers.standard.operators.bash import BashOperator

default_args = {"owner": "vizarr", "start_date": datetime(2026, 1, 1), "retries": 1}
with DAG(dag_id="movielens_medallion_pipeline", default_args=default_args,
         schedule="@daily", catchup=False) as dag:
    bronze = BashOperator(task_id="bronze_ingestion",
        bash_command="cd /opt/airflow && DB_HOST=postgres DB_PORT=5432 DB_PASSWORD=$POSTGRES_PASSWORD RAW_PATH=/opt/airflow/data/raw/ python scripts/ingestion/ingest_bronze.py")
    dbt = BashOperator(task_id="dbt_transform",
        bash_command="cd /opt/airflow/movielens_dbt && dbt run --profiles-dir . && dbt test --profiles-dir .")
    bronze >> dbt
