-- Project: KigaliClean
CREATE OR REPLACE FUNCTION f_get_product_brand(p_barcode_in IN PRODUCT.product_barcode%TYPE)
RETURN VARCHAR2 AS
  v_brand BRAND.brand_name%TYPE;
BEGIN
  SELECT b.brand_name INTO v_brand
  FROM PRODUCT p JOIN BRAND b ON p.brand_id = b.brand_id
  WHERE p.product_barcode = p_barcode_in;
  RETURN v_brand;
EXCEPTION
  WHEN NO_DATA_FOUND THEN RAISE_APPLICATION_ERROR(-20011, 'Product with this barcode does not exist.');
END;
/
