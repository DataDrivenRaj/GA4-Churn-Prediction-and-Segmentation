 SELECT 
  cluster_id,
  COUNT(*) AS user_count,
  AVG(churn_probability) AS avg_churn_prob,
  AVG(recency_days) AS avg_recency,
  AVG(total_revenue) AS avg_revenue,
  AVG(purchases) AS avg_purchases,
  AVG(page_views) AS avg_page_views,
  MAX(traffic_source) AS common_traffic_source,
  MAX(device_category) AS common_device
FROM `project-c7f272c8-dfe8-4632-94a.marketing_analytics.high_risk_with_clusters`
GROUP BY cluster_id
ORDER BY cluster_id;