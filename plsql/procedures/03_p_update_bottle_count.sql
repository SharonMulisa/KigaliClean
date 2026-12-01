-- Project: KigaliClean
-- File: 03_p_update_bottle_count.sql

CREATE OR REPLACE PROCEDURE p_update_bottle_count(
  p_scan_id_in IN SCAN.scan_id%TYPE,
  p_new_count_in IN SCAN.bottle_count%TYPE
) AS
BEGIN
  IF p_new_count_in < 1 THEN
    RAISE_APPLICATION_ERROR(-20007, 'Bottle count must be at least 1.');
  END IF;
  UPDATE SCAN SET bottle_count = p_new_count_in WHERE scan_id = p_scan_id_in;
  IF SQL%ROWCOUNT = 0 THEN
    RAISE_APPLICATION_ERROR(-20008, 'Scan ID not found.');
  END IF;
EXCEPTION
  WHEN OTHERS THEN
    RAISE_APPLICATION_ERROR(-20009, 'Could not update bottle count: ' || SQLERRM);
END;
/
