from pathlib import Path


def test_sql_files_exist():
    sql_dir = Path(__file__).resolve().parent.parent / "sql"
    sql_files = list(sql_dir.glob("*.sql"))
    assert len(sql_files) >= 2, "Expected at least 2 SQL transformation files"


def test_star_schema_contains_fact_and_dims():
    sql_file = (
        Path(__file__).resolve().parent.parent / "sql" / "02_star_schema.sql"
    )
    content = sql_file.read_text(encoding="utf-8")
    assert "dim_customers" in content
    assert "dim_products" in content
    assert "fct_orders" in content
