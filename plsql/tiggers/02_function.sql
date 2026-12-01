-- Name: Mulisa Sharon
-- Student ID: 20251IMA030
-- Group: C
-- Project: KIGALICLEAN

CREATE OR REPLACE FUNCTION fn_is_blocked_day(p_test_date IN DATE DEFAULT SYSDATE)
RETURN VARCHAR2 IS
  v_day VARCHAR2(3);
  v_count NUMBER;
BEGIN
  -- 1. Weekday? Mon=1 ... Sun=7 in NLS, we use TO_CHAR DY
  v_day := TO_CHAR(p_test_date, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH');
  IF v_day IN ('MON','TUE','WED','THU','FRI') THEN
    RETURN 'DENIED - Weekday: ' || v_day;
  END IF;
  -- 2. Holiday in upcoming month?
  -- Upcoming month = next month from TODAY. If test date is in that month and in HOLIDAYS, block it.
  -- Also block if test date itself is a holiday (for testing)
  SELECT COUNT(*) INTO v_count FROM HOLIDAYS
  WHERE TRUNC(holiday_date) = TRUNC(p_test_date);
  IF v_count > 0 THEN
    RETURN 'DENIED - Public Holiday';
  END IF;
  RETURN 'ALLOWED - Weekend, not holiday';
EXCEPTION
  WHEN OTHERS THEN RETURN 'DENIED - Error: ' || SQLERRM;
END;
/

-- Test it - THIS is your screenshot for Q1 + Q7:
SELECT fn_is_blocked_day(TO_DATE('2026-12-01','YYYY-MM-DD')) AS tue_dec1 FROM DUAL;
SELECT fn_is_blocked_day(TO_DATE('2026-12-05','YYYY-MM-DD')) AS sat_dec5 FROM DUAL;
SELECT fn_is_blocked_day(TO_DATE('2026-12-25','YYYY-MM-DD')) AS christmas FROM DUAL;
SELECT fn_is_blocked_day(TO_DATE('2027-01-01','YYYY-MM-DD')) AS newyear FROM DUAL;
