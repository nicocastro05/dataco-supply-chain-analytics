WITH product_views AS (
  SELECT 
    LOWER(TRIM(product_name)) AS clean_product_name,
    COUNT(*) AS total_views,
    SUM(is_add_to_cart) AS total_add_to_carts
  FROM `deep-castle-511206-r3.supply_chain.clickstream_clean`
  GROUP BY clean_product_name
),
product_orders AS (
  SELECT 
    LOWER(TRIM(product_name)) AS clean_product_name,
    COUNT(order_item_id) AS total_items,
    SUM(is_late) AS total_late_items,
    ROUND( (CAST(SUM(is_late) AS FLOAT64) / COUNT(order_item_id)) * 100, 2) AS late_rate_pct
  FROM `deep-castle-511206-r3.supply_chain.orders_clean`
  GROUP BY clean_product_name
)
SELECT 
  pv.clean_product_name,
  pv.total_views,
  pv.total_add_to_carts,
  po.total_items,
  po.late_rate_pct
FROM product_views pv
JOIN product_orders po 
  ON pv.clean_product_name = po.clean_product_name
ORDER BY pv.total_views DESC
LIMIT 20;