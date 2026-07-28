 CREATE OR REPLACE TABLE `project-c7f272c8-dfe8-4632-94a.marketing_analytics.final_marketing_segments` AS
SELECT 
  user_pseudo_id,
  churn_probability,
  cluster_id,
  recency_days,
  total_revenue,
  purchases,
  page_views,
  traffic_source,
  device_category,
  CASE 
    WHEN cluster_id = 1 THEN 'Window Shoppers at Risk'
    WHEN cluster_id = 2 THEN 'Browsers with Some Interest'
    WHEN cluster_id = 3 THEN 'Past Buyers at Risk'
  END AS cluster_name,
  CASE 
    WHEN cluster_id = 1 THEN 'Send automated cart-abandonment email with 10% discount'
    WHEN cluster_id = 2 THEN 'Run retargeting ads with personalized product recommendations'
    WHEN cluster_id = 3 THEN 'Invite to VIP loyalty program / special offer via Google Ads'
  END AS recommended_action
FROM `project-c7f272c8-dfe8-4632-94a.marketing_analytics.high_risk_with_clusters`;