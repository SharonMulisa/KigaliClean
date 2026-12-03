-- Name: Mulisa Sharon | ID: 20251IMA030 | Group: GROUP C | PDB: Kigaliclean
-- Phase 7 - Security Demo

-- TEST 1: Rule enforcement - Try to INSERT on weekday/holiday, must be DENIED
INSERT INTO PRODUCT (product_id, product_name, product_date) VALUES (999, 'Test Product', SYSDATE);
-- Expected: ORA-20001 / ORA-20002 - Action denied on weekday/holiday

-- TEST 2: Auditing - Show the DENIED row still saved
SELECT audit_id, audit_user, audit_date, table_name, operation, result
FROM AUDIT_LOG
ORDER BY audit_date DESC;
-- Expected: You see DENIED, your username, PRODUCT, INSERT

-- TEST 3: Access control - Normal user cannot insert into HOLIDAY
-- Run as normal user:
-- INSERT INTO HOLIDAY VALUES (...); -- Must fail: insufficient privileges

-- TEST 4: SQL Injection - This must return 0 rows, NOT all data
SELECT * FROM PRODUCT WHERE product_name = ''' OR ''1''=''1';
-- Expected: 0 rows - bind variables block it
-- Safe version: SELECT * FROM PRODUCT WHERE product_name = :p_name;
