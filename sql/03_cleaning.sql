CREATE OR REPLACE TABLE `deep-castle-511206-r3.supply_chain.orders_clean` AS
SELECT
  Type AS payment_type,
  `Days for shipping _real_` AS actual_shipping_days,
  `Days for shipment _scheduled_` AS scheduled_shipping_days,
  `Benefit per order` AS benefit_per_order,
  `Sales per customer` AS sales_per_customer,
  `Delivery Status` AS delivery_status,
  Late_delivery_risk,
  `Category Id` AS category_id,
  `Category Name` AS category_name,
  `Customer City` AS customer_city,
  `Customer Country` AS customer_country,
  `Customer Id` AS customer_id,
  `Customer Segment` AS customer_segment,
  `Customer State` AS customer_state,
  `Department Id` AS department_id,
  `Department Name` AS department_name,
  Market,
  `Order City` AS order_city,
  `Order Country` AS order_country,
  `Order Customer Id` AS order_customer_id,
  `order date _DateOrders_` AS order_date,
  `Order Id` AS order_id,
  `Order Item Cardprod Id` AS product_card_id,
  `Order Item Discount` AS item_discount,
  `Order Item Discount Rate` AS item_discount_rate,
  `Order Item Id` AS order_item_id,
  `Order Item Product Price` AS item_product_price,
  `Order Item Profit Ratio` AS item_profit_ratio,
  `Order Item Quantity` AS item_quantity,
  Sales AS sales_pre_discount,
  `Order Item Total` AS item_total_revenue,
  `Order Profit Per Order` AS item_profit,
  `Order Region` AS order_region,
  `Order State` AS order_state,
  `Order Status` AS order_status,
  CAST(`Order Zipcode` AS STRING) AS order_zipcode,
  `Product Card Id` AS product_id,
  `Product Category Id` AS product_category_id,
  `Product Name` AS product_name,
  `Product Price` AS product_price,
  `Product Status` AS product_status,
  `shipping date _DateOrders_` AS shipping_date,
  `Shipping Mode` AS shipping_mode
FROM `deep-castle-511206-r3.supply_chain_raw.orders_raw`;

CREATE OR REPLACE TABLE `deep-castle-511206-r3.supply_chain.clickstream_clean` AS
SELECT
  Product AS product_name,
  Category AS category_name,
  Department AS department_name,
  Date AS view_date,
  Hour AS view_hour,
  ip AS visitor_ip,
  url AS page_url,
  CASE 
    WHEN url LIKE '%/add_to_cart' THEN 1 
    ELSE 0 
  END AS is_add_to_cart
FROM `deep-castle-511206-r3.supply_chain_raw.clickstream_raw`;