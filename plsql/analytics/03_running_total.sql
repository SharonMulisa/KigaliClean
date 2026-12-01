-- Business Q: What is the cumulative total per country toward target?
SELECT scan_country, scan_id, bottle_count,
  SUM(bottle_count) OVER (PARTITION BY scan_country ORDER BY scan_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM SCAN;
