<<<<<<< HEAD
# E-Commerce Sales Data Analysis Pipeline

A small ETL project for the Data Engineering CA.
It reads Superstore sales data from a CSV file, cleans it with Pandas,
loads it into MySQL and shows the results in a Tableau dashboard.

## What the pipeline does

1. **Extract** - reads `data/raw/Sample - Superstore.csv` (latin1 encoding)
2. **Transform** - cleans column names, trims spaces, converts dates,
   fixes postal codes and adds `order_year`, `order_month`, `delivery_days`
3. **Load** - saves `data/processed/clean_sales.csv` and loads table `sales` into MySQL
4. **Log** - writes every step to `logs/pipeline_log.txt`

The `sales` table is rebuilt on every run (full refresh), so running the
pipeline again does not create duplicate rows. This is not incremental loading.

## Folder structure

```
ecommerce-etl-pipeline/
├── data/
│   ├── raw/              original Kaggle CSV (never edited)
│   └── processed/        clean_sales.csv created by the pipeline
├── notebooks/            01_data_profiling.ipynb (EDA)
├── sql/                  analysis_queries.sql
├── src/
│   ├── pipeline.py       the full ETL pipeline
│   └── test_connection.py   checks the MySQL connection
├── logs/                 pipeline_log.txt
├── tableau/              dashboard image / workbook
├── docs/                 project report
├── .env                  database login (not uploaded to GitHub)
├── .gitignore
├── requirements.txt
└── README.md
```

## How to run

1. Install Python and MySQL. Create a database named `ecommerce_etl`
   and a user for it.
2. Create a `.env` file in the project folder:

```
DB_HOST=localhost
DB_PORT=3306
DB_USER=etl_user
DB_PASSWORD=your_password_here
DB_NAME=ecommerce_etl
```

3. In Command Prompt:

```
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
python src\test_connection.py
python src\pipeline.py
```

4. Check in MySQL Workbench: `SELECT COUNT(*) FROM ecommerce_etl.sales;`
5. Open `data/processed/clean_sales.csv` in Tableau Public.

## Tools used

Python 3.14.0, Pandas 3.1.2, NumPy 2.5.5, SQLAlchemy 2.1.10, PyMySQL 1.2.4,
MySQL 8.0.44, Jupyter, Tableau Public Desktop 2025.2.4, VS Code (Windows).

## Dataset

Superstore Dataset on Kaggle: https://www.kaggle.com/datasets/vivek468/superstore-dataset-final
(9,994 rows, 21 columns, orders from 2014-01-03 to 2017-12-30).
Kaggle lists the licence as "Other (specified in description)".

## Limitations

- Tableau Public has no MySQL connector, so the dashboard reads the clean CSV.
- The dataset has no order status and no currency (dollars assumed).
- One table only; no incremental loading.
=======
# ecommerce-etl-pipeline
>>>>>>> 8602c1fcff4db1c9d515cac50e83751ce7ed30f4
