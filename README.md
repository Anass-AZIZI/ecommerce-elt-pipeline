# E-Commerce ELT Data Pipeline

[![CI](https://github.com/Anass-AZIZI/ecommerce-elt-pipeline/actions/workflows/ci.yml/badge.svg)](https://github.com/Anass-AZIZI/ecommerce-elt-pipeline/actions/workflows/ci.yml)
![Python](https://img.shields.io/badge/Python-3.11-3776AB?logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-4169E1?logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker&logoColor=white)

A containerized **ELT (Extract, Load, Transform)** pipeline that ingests raw e-commerce order data into **PostgreSQL**, transforms it into a **star-schema data warehouse** using modular SQL, and runs automated data quality checks via `pytest` and **GitHub Actions CI**.

---

## Architecture

```
Raw CSV / API Data ──▶ Python Extractor ──▶ PostgreSQL (raw schema)
                                                  │
                                                  ▼
Analytics / BI ◀── PostgreSQL (analytics) ◀── SQL Transformations (Star Schema)
                                                  │
                                                  ▼
                                        pytest Data Quality Checks
```

## Key Features
- **Idempotent Ingestion**: Safely re-runnable Python loader using `ON CONFLICT` / staging tables.
- **Star Schema Modeling**: Transforms raw orders into `dim_customers`, `dim_products`, and `fct_orders`.
- **Containerized**: One-command local setup with `docker compose up --build`.
- **CI/CD & Testing**: Automated linting (`ruff`) and unit/data-quality tests (`pytest`) on every push.

---

## Quick Start

```bash
# 1. Clone the repository
git clone https://github.com/Anass-AZIZI/ecommerce-elt-pipeline.git
cd ecommerce-elt-pipeline

# 2. Start PostgreSQL & run the pipeline
docker compose up --build
```

### Run Tests Locally
```bash
pip install -r requirements.txt
pytest tests/ -v
```
