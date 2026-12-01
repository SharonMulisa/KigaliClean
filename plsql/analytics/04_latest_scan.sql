-- Business Q: What is the latest scan for each product?
SELECT * FROM (
  SELECT product_barcode, scan_id, bottle_count,
    ROW_NUMBER() OVER (PARTITION BY product_barcode ORDER BY scan_id DESC) AS rn
  FROM SCAN
) WHERE rn = 1;
