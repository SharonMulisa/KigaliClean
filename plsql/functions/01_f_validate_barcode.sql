-- Project: KigaliClean
CREATE OR REPLACE FUNCTION f_validate_barcode(p_barcode_in IN PRODUCT.product_barcode%TYPE)
RETURN NUMBER AS
  v_count NUMBER;
BEGIN
  SELECT COUNT(*) INTO v_count FROM PRODUCT WHERE product_barcode = p_barcode_in;
  IF v_count > 0 THEN RETURN 1; ELSE RETURN 0; END IF;
EXCEPTION WHEN OTHERS THEN RETURN 0;
END;
/
