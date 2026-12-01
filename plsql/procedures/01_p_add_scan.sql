-- Name: KigaliClean
-- Project: KigaliClean
-- File: 01_p_add_scan.sql

CREATE OR REPLACE PROCEDURE p_add_scan(
  p_barcode_in IN SCAN.product_barcode%TYPE,
  p_country_in IN SCAN.scan_country%TYPE,
  p_count_in IN SCAN.bottle_count%TYPE,
  p_scan_id_out OUT SCAN.scan_id%TYPE
) AS
  e_invalid_country EXCEPTION;
  v_exists NUMBER;
BEGIN
  IF p_count_in < 1 OR p_count_in > 1000 THEN
    RAISE_APPLICATION_ERROR(-20001, 'Bottle count must be between 1 and 1000.');
  END IF;

  SELECT COUNT(*) INTO v_exists FROM COUNTRY WHERE country_code = p_country_in;
  IF v_exists = 0 THEN
    RAISE e_invalid_country;
  END IF;

  INSERT INTO SCAN(scan_id, product_barcode, scan_country, bottle_count)
  VALUES (scan_seq.NEXTVAL, p_barcode_in, p_country_in, p_count_in)
  RETURNING scan_id INTO p_scan_id_out;

EXCEPTION
  WHEN e_invalid_country THEN
    RAISE_APPLICATION_ERROR(-20002, 'Scan country is not valid.');
  WHEN NO_DATA_FOUND THEN
    RAISE_APPLICATION_ERROR(-20003, 'Product with this barcode does not exist.');
  WHEN OTHERS THEN
    RAISE_APPLICATION_ERROR(-20004, 'Could not add scan: ' || SQLERRM);
END;
/
