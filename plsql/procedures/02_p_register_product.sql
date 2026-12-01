-- Project: KigaliClean
-- File: 02_p_register_product.sql

CREATE OR REPLACE PROCEDURE p_register_product(
  p_barcode_in IN PRODUCT.product_barcode%TYPE,
  p_label_in IN PRODUCT.product_label%TYPE,
  p_size_in IN PRODUCT.product_size%TYPE,
  p_weight_in IN PRODUCT.bottle_weight%TYPE,
  p_brand_in IN PRODUCT.brand_id%TYPE,
  p_msg_inout IN OUT VARCHAR2
) AS
BEGIN
  INSERT INTO PRODUCT(product_barcode, product_label, product_size, bottle_weight, brand_id)
  VALUES (p_barcode_in, p_label_in, p_size_in, p_weight_in, p_brand_in);
  p_msg_inout := 'Product registered successfully.';
EXCEPTION
  WHEN DUP_VAL_ON_INDEX THEN
    p_msg_inout := 'This product already exists.';
    RAISE_APPLICATION_ERROR(-20005, p_msg_inout);
  WHEN OTHERS THEN
    RAISE_APPLICATION_ERROR(-20006, 'Could not register product: ' || SQLERRM);
END;
/
