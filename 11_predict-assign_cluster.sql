 CREATE OR REPLACE TABLE `project-c7f272c8-dfe8-4632-94a.marketing_analytics.high_risk_with_clusters` AS
SELECT 
  h.*,
  CENTROID_ID AS cluster_id
FROM ML.PREDICT(MODEL `project-c7f272c8-dfe8-4632-94a.marketing_analytics.churn_segments`,
  (SELECT * FROM `project-c7f272c8-dfe8-4632-94a.marketing_analytics.high_risk_users`)) h;