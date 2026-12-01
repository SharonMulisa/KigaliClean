-- Project: KigaliClean - Test all + Transaction proof
-- Run connected to your PDB

-- 1. Normal: add scan
DECLARE v_id NUMBER; BEGIN p_add_scan('123456', 'RW', 10, v_id); DBMS_OUTPUT.PUT_LINE('Added scan: ' || v_id); END;
/

-- 2. Edge: bottle_count = 1 (minimum, should pass)
DECLARE v_id NUMBER; BEGIN p_add_scan('123456', 'RW', 1, v_id); DBMS_OUTPUT.PUT_LINE('Edge 1 passed: ' || v_id); END;
/

-- 3. Invalid: bottle_count = 0 (should fail with -20001)
DECLARE v_id NUMBER; BEGIN p_add_scan('123456', 'RW', 0, v_id); END;
/

-- 4. Invalid: bad country (should fail with -20002)
DECLARE v_id NUMBER; BEGIN p_add_scan('123456', 'XX', 5, v_id); END;
/

-- 5. Functions
SELECT f_total_bottles_by_country('RW') AS total_rw FROM DUAL;
SELECT f_validate_barcode('123456') AS is_valid FROM DUAL;
SELECT f_get_product_brand('123456') AS brand FROM DUAL;

-- 6. Transaction proof: must leave data unchanged if it fails part-way
-- Check total before
SELECT COUNT(*) AS before_count FROM SCAN;
SAVEPOINT before_test;
BEGIN p_add_scan('123456', 'RW', 5, :v_id); p_add_scan('123456', 'XX', 5, :v_id); END;
-- This second one fails, so:
ROLLBACK TO SAVEPOINT before_test;
-- Check total after - must be same as before
SELECT COUNT(*) AS after_count FROM SCAN;

-- 7. Prove all objects are VALID
SELECT object_name, object_type, status FROM user_objects WHERE status = 'INVALID';
-- Should return NO rows
