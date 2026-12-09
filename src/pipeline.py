import os
import pandas as pd
from datetime import datetime
from dotenv import load_dotenv
from sqlalchemy import create_engine
from sqlalchemy.engine import URL

load_dotenv()

raw_file = "data/raw/Sample - Superstore.csv"
clean_file = "data/processed/clean_sales.csv"
log_file = "logs/pipeline_log.txt"


# print karta hai aur log file me bhi likhta hai
def write_log(message):
    line = str(datetime.now())[:19] + " - " + message
    print(line)
    with open(log_file, "a") as f:
        f.write(line + "\n")


# Step 1: file READ
def extract():
    df = pd.read_csv(raw_file, encoding="latin1")
    write_log("Extract done. Rows: " + str(len(df)))
    return df


# Step 2: data CLEAN
def transform(df):
    rows_before = len(df)

    # column NME simple IN SMALL BCZ EASY TO READ
    df.columns = df.columns.str.lower().str.replace(" ", "_").str.replace("-", "_")

    # extra space
    df["product_name"] = df["product_name"].str.strip()

    # duplicate rows
    df = df.drop_duplicates()

    # WRONG  quantity OR WRONG sales REMOVES
    df = df[(df["quantity"] > 0) & (df["sales"] >= 0)]

    # text dates TO REAL DATE
    df["order_date"] = pd.to_datetime(df["order_date"], format="%m/%d/%Y")
    df["ship_date"] = pd.to_datetime(df["ship_date"], format="%m/%d/%Y")

    # postal code 5 digit 
    df["postal_code"] = df["postal_code"].astype(str).str.zfill(5)

    # nEW columns
    df["order_year"] = df["order_date"].dt.year
    df["order_month"] = df["order_date"].dt.month
    df["delivery_days"] = (df["ship_date"] - df["order_date"]).dt.days

    write_log("Transform done. Rows removed: " + str(rows_before - len(df)))
    return df


# Step 3: MySQL 
def load(df):
    url = URL.create(
        "mysql+pymysql",
        username=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        host=os.getenv("DB_HOST"),
        port=int(os.getenv("DB_PORT")),
        database=os.getenv("DB_NAME"),
    )
    engine = create_engine(url)
    # RMOVE OLD table ND MKE NEW ONE ON EVERY RUN , SO DUPLICATE NOT CREATED 
    df.to_sql("sales", engine, if_exists="replace", index=False)
    write_log("Load done. Rows in MySQL: " + str(len(df)))


def main():
    write_log("Pipeline started")
    try:
        df = extract()
        df = transform(df)
        df.to_csv(clean_file, index=False)
        write_log("Clean CSV saved for Tableau")
        load(df)
        write_log("Pipeline finished OK")
    except Exception as error:
        write_log("ERROR: " + str(error))


main()