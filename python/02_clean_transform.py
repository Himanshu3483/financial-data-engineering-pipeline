import pandas as pd
RAW_PATH="data/raw/financial_transactions_raw.csv"
OUTPUT_PATH="data/processed/financial_transactions_cleaned.csv"
df=pd.read_csv(RAW_PATH)
df["Transaction_Date"]=pd.to_datetime(df["Transaction_Date"],errors="coerce")
df["Customer_ID"]=pd.to_numeric(df["Customer_ID"],errors="coerce").fillna(-1).astype("int64")
df["Amount"]=pd.to_numeric(df["Amount"],errors="coerce").fillna(0)
df["Units"]=pd.to_numeric(df["Units"],errors="coerce")
for c in ["Transaction_Type","Channel","Region","Payment_Method","Status","Product_Name","Product_Category"]:
    df[c]=df[c].astype("string").str.strip()
before=len(df)
df=df.drop_duplicates(subset=["Transaction_ID"],keep="first")
dups=before-len(df)
bad=(df["Units"]<=0)|df["Units"].isna()
bad_n=int(bad.sum())
df=df.loc[~bad].copy()
df["Net_Amount"]=df["Amount"]
df["Month"]=df["Transaction_Date"].dt.to_period("M").astype(str)
df["Year"]=df["Transaction_Date"].dt.year
df["Month_Num"]=df["Transaction_Date"].dt.month
df["Is_Successful"]=(df["Status"]=="Completed").astype(int)
df.to_csv(OUTPUT_PATH,index=False)
print(f"Rows after cleaning: {len(df):,}")
print(f"Duplicate transactions removed: {dups}")
print(f"Invalid unit rows removed: {bad_n}")
print(f"Processed file: {OUTPUT_PATH}")
