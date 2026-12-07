ALTER TABLE `deep-castle-511206-r3.supply_chain.orders_clean`
ADD COLUMN is_late INT64;

UPDATE `deep-castle-511206-r3.supply_chain.orders_clean`
SET is_late = CASE 
  WHEN actual_shipping_days > scheduled_shipping_days THEN 1 
  ELSE 0 
END
WHERE is_late IS NULL;