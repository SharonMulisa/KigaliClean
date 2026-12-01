-- Project: KigaliClean
CREATE OR REPLACE PACKAGE pkg_kigaliclean AS
  c_MAX_BOTTLES CONSTANT NUMBER := 1000;
  c_MIN_BOTTLES CONSTANT NUMBER := 1;
  PROCEDURE p_add_scan(p_barcode_in IN SCAN.product_barcode%TYPE, p_country_in IN SCAN.scan_country%TYPE, p_count_in IN SCAN.bottle_count%TYPE, p_scan_id_out OUT SCAN.scan_id%TYPE);
  FUNCTION f_total_bottles_by_country(p_country_in IN SCAN.scan_country%TYPE) RETURN NUMBER;
  FUNCTION f_get_product_brand(p_barcode_in IN PRODUCT.product_barcode%TYPE) RETURN VARCHAR2;
END pkg_kigaliclean;
/
