 CREATE OR REPLACE MODEL `project-c7f272c8-dfe8-4632-94a.marketing_analytics.churn_segments`
OPTIONS(
  model_type = 'kmeans',
  num_clusters = 3,
  kmeans_init_method = 'RANDOM'
) AS
SELECT 
  recency_days,
  total_events,
  page_views,
  add_to_cart,
  purchases,
  total_revenue,
  purchase_rate,
  cart_add_rate,
  traffic_source,
  device_category
FROM `project-c7f272c8-dfe8-4632-94a.marketing_analytics.high_risk_users`;