import os
from dotenv import load_dotenv
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL

# Read the DB_* values from the .env file
load_dotenv()

url = URL.create(
    drivername="mysql+pymysql",
    username=os.getenv("DB_USER"),
    password=os.getenv("DB_PASSWORD"),
    host=os.getenv("DB_HOST"),
    port=int(os.getenv("DB_PORT")),
    database=os.getenv("DB_NAME"),
)

engine = create_engine(url)

with engine.connect() as conn:
    version = conn.execute(text("SELECT VERSION()")).scalar()
    database = conn.execute(text("SELECT DATABASE()")).scalar()

print("Connected to MySQL version:", version)
print("Current database:", database)