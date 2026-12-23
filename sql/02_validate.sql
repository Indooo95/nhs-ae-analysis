USE nhs_ae;
GO

SELECT
    check_name,
    expected,
    actual,
    CASE WHEN expected = actual THEN 'PASS' ELSE 'FAIL' END AS result
FROM (
    SELECT 'No TOTAL rows' AS check_name, 0 AS expected, COUNT(*) AS actual
    FROM dbo.ae_monthly
    WHERE org_code = 'TOTAL' OR org_name = 'TOTAL'

    UNION ALL
    SELECT '12 months loaded', 12, COUNT(DISTINCT month)
    FROM dbo.ae_monthly

    UNION ALL
    SELECT 'Row count matches Python', 2386, COUNT(*)
    FROM dbo.ae_monthly

    UNION ALL
    SELECT 'No negative attendances', 0, COUNT(*)
    FROM dbo.ae_monthly
    WHERE att_type1 < 0 OR att_type2 < 0 OR att_other < 0

    UNION ALL
    SELECT 'Type 1: over 4hrs never above attendances', 0, COUNT(*)
    FROM dbo.ae_monthly
    WHERE over4_type1 + over4_booked_type1 > att_type1 + att_booked_type1
) AS checks;