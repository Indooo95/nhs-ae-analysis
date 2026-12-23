import pandas as pd
import pyodbc
from pathlib import Path

PROJECT_DIR = Path(__file__).resolve().parent.parent
CLEAN_FILE = PROJECT_DIR / "data" / "clean" / "ae_monthly_clean.csv"
CONNECTION = (
    "DRIVER={ODBC Driver 18 for SQL Server};"
    r"SERVER=localhost\SQLEXPRESS;"
    "DATABASE=nhs_ae;"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

df = pd.read_csv(CLEAN_FILE)
columns = ", ".join(df.columns)
placeholders = ", ".join(["?"] * len(df.columns))
rows = df.astype(object).values.tolist()

conn = pyodbc.connect(CONNECTION)
cursor = conn.cursor()
cursor.execute("DELETE FROM dbo.ae_monthly")
cursor.fast_executemany = True
cursor.executemany(
    f"INSERT INTO dbo.ae_monthly ({columns}) VALUES ({placeholders})", rows
)
conn.commit()

cursor.execute("SELECT COUNT(*) FROM dbo.ae_monthly")
print(f"Loaded {cursor.fetchone()[0]} rows into dbo.ae_monthly")
conn.close()