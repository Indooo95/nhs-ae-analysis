# NHS England A&E Performance Analysis, 2025-26

An end-to-end analysis of NHS England's monthly A&E statistics, from raw published CSVs to a validated SQL Server database and an interactive Power BI dashboard.

![Dashboard](powerbi/dashboard.png)

## Question

How did major (Type 1) A&E departments in England perform against the 4-hour standard between April 2025 and March 2026, and where was performance weakest?

## Key findings

- **60.9%** of Type 1 attendances were admitted, transferred or discharged within 4 hours across the year, against a national standard of 95%.
- Performance followed a clear seasonal pattern: it fell from **63.1% in July** to a low of **57.3% in January 2026**, then recovered to **64.1% in March 2026**, the best month of the year.
- More than **17.1 million** Type 1 attendances were recorded, and around **571,000** patients waited over 12 hours from a decision to admit to admission.
- Performance varied widely between trusts, from **43.6%** (Mid Cheshire Hospitals) to **92.3%** (Sheffield Children's). Children's hospitals consistently ranked highest.

## Pipeline

```
NHS England CSVs (12 months)
  -> Python: clean and combine        (scripts/clean_ae_data.py)
  -> Python: load into SQL Server     (scripts/load_to_sql.py)
  -> SQL: schema, validation, analysis (sql/00-03)
  -> Power BI dashboard               (powerbi/nhs_ae_dashboard.pbix)
```

## Data quality and validation

The raw files contained several issues, documented in [docs/data_dictionary.md](docs/data_dictionary.md):

- Each file ends with a TOTAL row. The February 2026 file labels it differently in the Period column, so it initially passed through the filter. A SQL check caught the issue, and the filter was changed to use the organisation code instead.
- Region names contain trailing spaces, one column header contains a typo, and the period is stored as a text code rather than a date.
- File names are inconsistent, so the pipeline identifies each month from the data itself, not from the file name.
- Only 121 of around 198 organisations have a Type 1 department. Trust rankings are restricted to these, so that walk-in centres are not compared with major hospitals.

`sql/02_validate.sql` runs five automated pass/fail checks after each load: no TOTAL rows, 12 months present, row counts matching the Python output, no negative values, and no more 4-hour breaches than attendances. All five pass.

## Tools

Python (pandas, pyodbc) · SQL Server Express · T-SQL · Power BI (DAX) · Git

## How to run

1. Install the packages: `pip install -r requirements.txt`
2. Create the database and table: run `sql/00_create_database.sql`, then `sql/01_schema.sql`, in SSMS.
3. Clean the data: `python scripts/clean_ae_data.py`
4. Load it into SQL Server: `python scripts/load_to_sql.py`
5. Validate it: run `sql/02_validate.sql`
6. Open `powerbi/nhs_ae_dashboard.pbix` in Power BI Desktop and refresh.

## Repository structure

```
data/raw/     original NHS England CSVs (unchanged)
data/clean/   combined, cleaned dataset
scripts/      Python cleaning and loading scripts
sql/          numbered SQL scripts: create, schema, validate, analyse
powerbi/      Power BI report and screenshot
docs/         data dictionary and data-quality notes
```

## Source

NHS England, [A&E Attendances and Emergency Admissions 2025-26](https://www.england.nhs.uk/statistics/statistical-work-areas/ae-waiting-times-and-activity/ae-attendances-and-emergency-admissions-2025-26/). Contains public sector information licensed under the Open Government Licence v3.0.

Project structure inspired by [kdhanesh619/nhs-ae-performance-analysis](https://github.com/kdhanesh619/nhs-ae-performance-analysis).