SELECT 
  is_late,
  COUNT(order_item_id) AS total_items,
  ROUND(SUM(item_profit), 2) AS total_profit
FROM `deep-castle-511206-r3.supply_chain.orders_clean`
GROUP BY is_late
ORDER BY is_late;