-- Business Q: Is scanning for a product going up or down vs previous scan?
SELECT product_barcode, scan_id, bottle_count,
  LAG(bottle_count) OVER (PARTITION BY product_barcode ORDER BY scan_id) AS prev_scan,
  bottle_count - LAG(bottle_count) OVER (PARTITION BY product_barcode ORDER BY scan_id) AS change_vs_prev
FROM SCAN;
