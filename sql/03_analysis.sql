USE nhs_ae;
GO

-- Q1: National 4-hour performance by month
SELECT
    month,
    SUM(att_type1 + att_booked_type1) AS type1_attendances,
    CAST(100.0 * (1 - 1.0 * SUM(over4_type1 + over4_booked_type1)
        / SUM(att_type1 + att_booked_type1)) AS DECIMAL(5,1)) AS type1_pct_within_4hrs,
    CAST(100.0 * (1 - 1.0 * SUM(over4_type1 + over4_type2 + over4_other
        + over4_booked_type1 + over4_booked_type2 + over4_booked_other)
        / SUM(att_type1 + att_type2 + att_other
        + att_booked_type1 + att_booked_type2 + att_booked_other)) AS DECIMAL(5,1)) AS all_pct_within_4hrs
FROM dbo.ae_monthly
GROUP BY month
ORDER BY month;

-- Q2: Top 10 trusts by Type 1 4-hour performance (whole year)
SELECT TOP 10
    org_code,
    org_name,
    region,
    SUM(att_type1 + att_booked_type1) AS type1_attendances,
    CAST(100.0 * (1 - 1.0 * SUM(over4_type1 + over4_booked_type1)
        / SUM(att_type1 + att_booked_type1)) AS DECIMAL(5,1)) AS type1_pct_within_4hrs
FROM dbo.ae_monthly
WHERE att_type1 > 0
GROUP BY org_code, org_name, region
ORDER BY type1_pct_within_4hrs DESC;

-- Q3: Type 1 4-hour performance and 12-hour waits by region (whole year)
SELECT
    region,
    SUM(att_type1 + att_booked_type1) AS type1_attendances,
    CAST(100.0 * (1 - 1.0 * SUM(over4_type1 + over4_booked_type1)
        / SUM(att_type1 + att_booked_type1)) AS DECIMAL(5,1)) AS type1_pct_within_4hrs,
    SUM(dta_wait_12plus_hrs) AS waits_12plus_hrs
FROM dbo.ae_monthly
GROUP BY region
ORDER BY type1_pct_within_4hrs DESC;