-- Project: KigaliClean
-- Explicit cursor + BULK COLLECT + FORALL

CREATE OR REPLACE PROCEDURE p_process_scans_bulk AS
  CURSOR c_all_scans IS
    SELECT scan_id, bottle_count FROM SCAN WHERE bottle_count > 0;
  TYPE t_scan_tab IS TABLE OF c_all_scans%ROWTYPE;
  v_scans t_scan_tab;
BEGIN
  OPEN c_all_scans;
  LOOP
    FETCH c_all_scans BULK COLLECT INTO v_scans LIMIT 100;
    EXIT WHEN v_scans.COUNT = 0;
    -- Example bulk work: here we just prove bulk processing works
    -- In real use, you could update a summary table with FORALL
    FORALL i IN 1..v_scans.COUNT
      UPDATE SCAN SET bottle_count = bottle_count WHERE scan_id = v_scans(i).scan_id;
  END LOOP;
  CLOSE c_all_scans;
EXCEPTION
  WHEN OTHERS THEN
    IF c_all_scans%ISOPEN THEN CLOSE c_all_scans; END IF;
    RAISE_APPLICATION_ERROR(-20012, 'Bulk processing failed: ' || SQLERRM);
END;
/
