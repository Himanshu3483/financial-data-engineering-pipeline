import os
import pandas as pd
from sqlalchemy import create_engine, text
DATABASE_URL=os.getenv("DATABASE_URL")
if not DATABASE_URL: raise ValueError("Set DATABASE_URL before running.")
df=pd.read_csv("data/processed/financial_transactions_cleaned.csv")
engine=create_engine(DATABASE_URL)
df.to_sql("financial_transactions",engine,if_exists="replace",index=False,method="multi",chunksize=1000)
with engine.connect() as conn:
    count=conn.execute(text("SELECT COUNT(*) FROM financial_transactions")).scalar()
print(f"Loaded {count:,} rows into financial_transactions.")
