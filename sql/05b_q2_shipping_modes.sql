SELECT 
  shipping_mode,
  COUNT(order_item_id) AS total_items,
  SUM(is_late) AS total_late_items,
  ROUND(
    (CAST(SUM(is_late) AS FLOAT64) / COUNT(order_item_id)) * 100, 
    2
  ) AS late_rate_pct
FROM `deep-castle-511206-r3.supply_chain.orders_clean`
GROUP BY shipping_mode
ORDER BY late_rate_pct DESC;