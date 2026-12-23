# Data dictionary: NHS A&E monthly data

**Source:** NHS England, A&E Attendances and Emergency Admissions, monthly CSVs, April 2025 to March 2026.

**One row =** one NHS organisation (trust or site) in one month.

## Known data-quality issues
1. Last row is a TOTAL row. Remove it before analysis. Filter on Org Code, not Period: the February 2026 file labels its TOTAL row with a month code in Period.
2. Parent Org has trailing spaces in most rows. Trim them.
3. Column header typo: "4-12 hs" should be "4-12 hrs".
4. Period is a code (MSitAE-APRIL-2025), not a date. Convert it.
5. Only 121 of 198 organisations have a Type 1 A&E department.
6. One organisation has all zeros (EAST BERKS PRIMARY CARE OOH).

## Columns

| # | Original name | Clean name | Type | Meaning |
|---|---|---|---|---|
| 1 | Period | period | text code | Month, e.g. MSitAE-APRIL-2025. Converted to a date |
| 2 | Org Code | org_code | text | NHS organisation code, e.g. RRK |
| 3 | Parent Org | region | text | NHS England region (trailing spaces trimmed) |
| 4 | Org name | org_name | text | Full organisation name |
| 5 | A&E attendances Type 1 | att_type1 | whole number | Attendances at major emergency departments |
| 6 | A&E attendances Type 2 | att_type2 | whole number | Attendances at single-specialty A&E, e.g. eye hospitals |
| 7 | A&E attendances Other A&E Department | att_other | whole number | Attendances at urgent treatment centres, minor injury units and walk-in centres |
| 8 | A&E attendances Booked Appointments Type 1 | att_booked_type1 | whole number | Booked attendances at Type 1 departments |
| 9 | A&E attendances Booked Appointments Type 2 | att_booked_type2 | whole number | Booked attendances at Type 2 departments |
| 10 | A&E attendances Booked Appointments Other Department | att_booked_other | whole number | Booked attendances at other departments |
| 11 | Attendances over 4hrs Type 1 | over4_type1 | whole number | Type 1 attendances lasting more than 4 hours |
| 12 | Attendances over 4hrs Type 2 | over4_type2 | whole number | Type 2 attendances lasting more than 4 hours |
| 13 | Attendances over 4hrs Other Department | over4_other | whole number | Other-department attendances lasting more than 4 hours |
| 14 | Attendances over 4hrs Booked Appointments Type 1 | over4_booked_type1 | whole number | Booked Type 1 attendances lasting more than 4 hours |
| 15 | Attendances over 4hrs Booked Appointments Type 2 | over4_booked_type2 | whole number | Booked Type 2 attendances lasting more than 4 hours |
| 16 | Attendances over 4hrs Booked Appointments Other Department | over4_booked_other | whole number | Booked other-department attendances lasting more than 4 hours |
| 17 | Patients who have waited 4-12 hs from DTA to admission | dta_wait_4_12hrs | whole number | Waited 4 to 12 hours from decision to admit (DTA) to getting a bed |
| 18 | Patients who have waited 12+ hrs from DTA to admission | dta_wait_12plus_hrs | whole number | Waited over 12 hours from decision to admit to getting a bed |
| 19 | Emergency admissions via A&E - Type 1 | emerg_adm_type1 | whole number | Emergency admissions through Type 1 departments |
| 20 | Emergency admissions via A&E - Type 2 | emerg_adm_type2 | whole number | Emergency admissions through Type 2 departments |
| 21 | Emergency admissions via A&E - Other A&E department | emerg_adm_other | whole number | Emergency admissions through other departments |
| 22 | Other emergency admissions | emerg_adm_not_ae | whole number | Emergency admissions that did not come through A&E |

## Key measure

**4-hour performance** = 1 − (attendances over 4 hours ÷ total attendances).

April 2025 check: 74.8% for all types; 60.2% for Type 1 only.