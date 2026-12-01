-- Project: KigaliClean
CREATE OR REPLACE FUNCTION f_total_bottles_by_country(p_country_in IN SCAN.scan_country%TYPE)
RETURN NUMBER AS
  v_total NUMBER := 0;
BEGIN
  SELECT NVL(SUM(bottle_count),0) INTO v_total FROM SCAN WHERE scan_country = p_country_in;
  RETURN v_total;
EXCEPTION WHEN OTHERS THEN RAISE_APPLICATION_ERROR(-20010, 'Could not calculate total: ' || SQLERRM);
END;
/
