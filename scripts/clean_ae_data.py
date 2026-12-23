import pandas as pd
from pathlib import Path


PROJECT_DIR = Path(__file__).resolve().parent.parent
RAW_DIR = PROJECT_DIR / "data" / "raw"
CLEAN_DIR = PROJECT_DIR / "data" / "clean"
COLUMN_NAMES = {
    "Period": "period",
    "Org Code": "org_code",
    "Parent Org": "region",
    "Org name": "org_name",
    "A&E attendances Type 1": "att_type1",
    "A&E attendances Type 2": "att_type2",
    "A&E attendances Other A&E Department": "att_other",
    "A&E attendances Booked Appointments Type 1": "att_booked_type1",
    "A&E attendances Booked Appointments Type 2": "att_booked_type2",
    "A&E attendances Booked Appointments Other Department": "att_booked_other",
    "Attendances over 4hrs Type 1": "over4_type1",
    "Attendances over 4hrs Type 2": "over4_type2",
    "Attendances over 4hrs Other Department": "over4_other",
    "Attendances over 4hrs Booked Appointments Type 1": "over4_booked_type1",
    "Attendances over 4hrs Booked Appointments Type 2": "over4_booked_type2",
    "Attendances over 4hrs Booked Appointments Other Department": "over4_booked_other",
    "Patients who have waited 4-12 hs from DTA to admission": "dta_wait_4_12hrs",
    "Patients who have waited 12+ hrs from DTA to admission": "dta_wait_12plus_hrs",
    "Emergency admissions via A&E - Type 1": "emerg_adm_type1",
    "Emergency admissions via A&E - Type 2": "emerg_adm_type2",
    "Emergency admissions via A&E - Other A&E department": "emerg_adm_other",
    "Other emergency admissions": "emerg_adm_not_ae",
}
csv_files = sorted(RAW_DIR.glob("*.csv"))
def clean_file(csv_path):
    df = pd.read_csv(csv_path)
    df = df[df["Org Code"] != "TOTAL"]
    df["Parent Org"] = df["Parent Org"].str.strip()
    df = df.rename(columns=COLUMN_NAMES)
    month_text = df["period"].str.replace("MSitAE-", "")
    df["month"] = pd.to_datetime(month_text, format="%B-%Y")
    return df


all_months = []
for csv_path in csv_files:
    all_months.append(clean_file(csv_path))

combined = pd.concat(all_months, ignore_index=True)
combined = combined.sort_values(["month", "org_code"])
CLEAN_DIR.mkdir(exist_ok=True)
combined.to_csv(CLEAN_DIR / "ae_monthly_clean.csv", index=False)
print(f"Saved {len(combined)} rows to {CLEAN_DIR}")