import pandas as pd
from sqlalchemy import create_engine, URL

print("Starting import...")

df = pd.read_csv("dataset/cleaned_customer_churn.csv")
print("CSV loaded:", len(df), "rows")

connection_url = URL.create(
    drivername="mysql+pymysql",
    username="root",
    password="-----------",
    host="127.0.0.1",
    port=3306,
    database="customer_churn_db"
)

engine = create_engine(connection_url)

df.to_sql(
    name="customers",
    con=engine,
    if_exists="append",
    index=False
)

print("Data imported successfully!")
print("Total records:", len(df))
