SELECT 
  market,
  shipping_mode,
  COUNT(order_item_id) AS total_items,
  SUM(is_late) AS total_late_items,
  ROUND( (CAST(SUM(is_late) AS FLOAT64) / COUNT(order_item_id)) * 100, 2) AS late_rate_pct,
  ROUND(SUM(CASE WHEN is_late = 1 THEN item_profit ELSE 0 END), 2) AS profit_tied_up_in_late_orders
FROM `deep-castle-511206-r3.supply_chain.orders_clean`
GROUP BY market, shipping_mode
ORDER BY profit_tied_up_in_late_orders DESC
LIMIT 10;