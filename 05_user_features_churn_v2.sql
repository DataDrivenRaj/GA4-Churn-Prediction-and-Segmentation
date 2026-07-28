 CREATE OR REPLACE TABLE `project-c7f272c8-dfe8-4632-94a.marketing_analytics.user_features_churn_v2` AS
WITH user_agg AS (
  SELECT 
    user_pseudo_id,
    MIN(DATE(event_ts)) AS first_date,
    MAX(DATE(event_ts)) AS last_date,
    COUNT(DISTINCT DATE(event_ts)) AS active_days,
    COUNT(*) AS total_events,
    COUNTIF(event_name = 'page_view') AS page_views,
    COUNTIF(event_name = 'add_to_cart') AS add_to_cart,
    COUNTIF(event_name = 'begin_checkout') AS begin_checkout,
    COUNTIF(event_name = 'purchase') AS purchases,
    SUM(purchase_revenue) AS total_revenue,
    MAX(source) AS traffic_source,
    MAX(device_category) AS device_category
  FROM `project-c7f272c8-dfe8-4632-94a.marketing_analytics.user_base`
  GROUP BY user_pseudo_id
)
SELECT 
  *,
  DATE_DIFF(last_date, first_date, DAY) AS days_active,
  SAFE_DIVIDE(purchases, NULLIF(page_views, 0)) AS purchase_rate,
  SAFE_DIVIDE(add_to_cart, NULLIF(page_views, 0)) AS cart_add_rate,
  CASE WHEN purchases > 0 THEN 1 ELSE 0 END AS is_purchaser,
  
  -- Better Churn Logic (No activity in last 21 days)
  CASE 
    WHEN last_date < DATE('2021-01-10') THEN 1 
    ELSE 0 
  END AS churned,
  
  -- Recency Feature
  DATE_DIFF(DATE('2021-01-31'), last_date, DAY) AS recency_days

FROM user_agg;