-- Project: KigaliClean
CREATE OR REPLACE PACKAGE BODY pkg_kigaliclean AS
  -- Private: hidden from other users
  FUNCTION f_is_valid_country(p_country_in IN VARCHAR2) RETURN BOOLEAN AS
    v_c NUMBER;
  BEGIN SELECT COUNT(*) INTO v_c FROM COUNTRY WHERE country_code = p_country_in; RETURN v_c > 0; END;

  PROCEDURE p_add_scan(p_barcode_in IN SCAN.product_barcode%TYPE, p_country_in IN SCAN.scan_country%TYPE, p_count_in IN SCAN.bottle_count%TYPE, p_scan_id_out OUT SCAN.scan_id%TYPE) AS
  BEGIN
    IF NOT f_is_valid_country(p_country_in) THEN RAISE_APPLICATION_ERROR(-20002, 'Scan country is not valid.'); END IF;
    INSERT INTO SCAN(scan_id, product_barcode, scan_country, bottle_count) VALUES (scan_seq.NEXTVAL, p_barcode_in, p_country_in, p_count_in) RETURNING scan_id INTO p_scan_id_out;
  END;

  FUNCTION f_total_bottles_by_country(p_country_in IN SCAN.scan_country%TYPE) RETURN NUMBER AS v_t NUMBER := 0;
  BEGIN SELECT NVL(SUM(bottle_count),0) INTO v_t FROM SCAN WHERE scan_country = p_country_in; RETURN v_t; END;

  FUNCTION f_get_product_brand(p_barcode_in IN PRODUCT.product_barcode%TYPE) RETURN VARCHAR2 AS v_b BRAND.brand_name%TYPE;
  BEGIN SELECT b.brand_name INTO v_b FROM PRODUCT p JOIN BRAND b ON p.brand_id = b.brand_id WHERE p.product_barcode = p_barcode_in; RETURN v_b; END;
END pkg_kigaliclean;
/
