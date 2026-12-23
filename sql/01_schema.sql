USE nhs_ae;
GO

DROP TABLE IF EXISTS dbo.ae_monthly;
GO

CREATE TABLE dbo.ae_monthly (
    period              VARCHAR(30)  NOT NULL,
    org_code            VARCHAR(10)  NOT NULL,
    region              VARCHAR(60)  NOT NULL,
    org_name            VARCHAR(150) NOT NULL,
    att_type1           INT NOT NULL,
    att_type2           INT NOT NULL,
    att_other           INT NOT NULL,
    att_booked_type1    INT NOT NULL,
    att_booked_type2    INT NOT NULL,
    att_booked_other    INT NOT NULL,
    over4_type1         INT NOT NULL,
    over4_type2         INT NOT NULL,
    over4_other         INT NOT NULL,
    over4_booked_type1  INT NOT NULL,
    over4_booked_type2  INT NOT NULL,
    over4_booked_other  INT NOT NULL,
    dta_wait_4_12hrs    INT NOT NULL,
    dta_wait_12plus_hrs INT NOT NULL,
    emerg_adm_type1     INT NOT NULL,
    emerg_adm_type2     INT NOT NULL,
    emerg_adm_other     INT NOT NULL,
    emerg_adm_not_ae    INT NOT NULL,
    month               DATE NOT NULL,
    CONSTRAINT pk_ae_monthly PRIMARY KEY (month, org_code)
);