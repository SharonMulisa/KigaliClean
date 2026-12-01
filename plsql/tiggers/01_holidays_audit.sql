-- Name: Mulisa Sharon
-- Student ID: 20251IMA030
-- Group: C
-- Project: KIGALICLEAN
-- File: 01_holidays_audit.sql

CREATE TABLE HOLIDAYS (
  holiday_date DATE PRIMARY KEY,
  holiday_name VARCHAR2(100) NOT NULL,
  holiday_month NUMBER(2) GENERATED ALWAYS AS (EXTRACT(MONTH FROM holiday_date)) VIRTUAL
);

CREATE TABLE AUDIT_LOG (
  log_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  log_user VARCHAR2(100),
  log_date DATE DEFAULT SYSDATE,
  log_time VARCHAR2(20),
  table_name VARCHAR2(50),
  operation VARCHAR2(10),
  result VARCHAR2(10),
  reason VARCHAR2(300)
);

-- Holidays for upcoming month: January 2027 (since today is Dec 2026)
-- Plus one in Dec 2026 to test holiday rule NOW
INSERT INTO HOLIDAYS VALUES (TO_DATE('2026-12-25','YYYY-MM-DD'), 'Christmas Day');
INSERT INTO HOLIDAYS VALUES (TO_DATE('2027-01-01','YYYY-MM-DD'), 'New Year Day');
INSERT INTO HOLIDAYS VALUES (TO_DATE('2027-01-02','YYYY-MM-DD'), 'New Year Holiday');
COMMIT;

SELECT * FROM HOLIDAYS;
SELECT * FROM AUDIT_LOG;
