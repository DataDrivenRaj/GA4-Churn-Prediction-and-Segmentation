 WITH funnel AS (
  SELECT 
    source,
    medium,
    COUNT(DISTINCT CASE WHEN event_name = 'view_item' THEN user_pseudo_id END) AS view_item,
    COUNT(DISTINCT CASE WHEN event_name = 'add_to_cart' THEN user_pseudo_id END) AS add_to_cart,
    COUNT(DISTINCT CASE WHEN event_name = 'begin_checkout' THEN user_pseudo_id END) AS begin_checkout,
    COUNT(DISTINCT CASE WHEN event_name = 'purchase' THEN user_pseudo_id END) AS purchase
  FROM `project-c7f272c8-dfe8-4632-94a.marketing_analytics.user_base`
  GROUP BY source, medium
)

SELECT 
  source, 
  medium,
  view_item,
  add_to_cart,
  begin_checkout,
  purchase,
  ROUND(100.0 * add_to_cart / NULLIF(view_item, 0), 1) AS view_to_cart_pct,
  ROUND(100.0 * begin_checkout / NULLIF(add_to_cart, 0), 1) AS cart_to_checkout_pct,
  ROUND(100.0 * purchase / NULLIF(begin_checkout, 0), 1) AS checkout_to_purchase_pct,
  ROUND(100.0 * purchase / NULLIF(view_item, 0), 1) AS overall_conversion_pct
FROM funnel
ORDER BY purchase DESC
LIMIT 10;