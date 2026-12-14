import os
from pathlib import Path
import psycopg2


def get_connection():
    db_url = os.getenv(
        "DATABASE_URL",
        "postgresql://de_user:de_password@localhost:5432/ecommerce_dw",
    )
    return psycopg2.connect(db_url)


def run_sql_file(cursor, path: Path) -> None:
    sql = path.read_text(encoding="utf-8")
    cursor.execute(sql)


def run_pipeline() -> None:
    sql_dir = Path(__file__).resolve().parent.parent / "sql"
    with get_connection() as conn:
        with conn.cursor() as cur:
            for sql_file in sorted(sql_dir.glob("*.sql")):
                print(f"Executing {sql_file.name}...")
                run_sql_file(cur, sql_file)
        conn.commit()
    print("ELT pipeline completed successfully.")


if __name__ == "__main__":
    run_pipeline()
