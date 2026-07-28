  CREATE OR REPLACE MODEL `project-c7f272c8-dfe8-4632-94a.marketing_analytics.churn_prediction_model_v2`
OPTIONS(
  model_type = 'boosted_tree_classifier',
  input_label_cols = ['churned'],
  data_split_method = 'RANDOM',
  data_split_eval_fraction = 0.2,
  max_iterations = 20,
  num_trials = 5   -- Auto hyperparameter tuning
) AS
SELECT 
  days_active,
  total_events,
  page_views,
  add_to_cart,
  begin_checkout,
  purchases,
  total_revenue,
  purchase_rate,
  cart_add_rate,
  is_purchaser,
  recency_days,
  traffic_source,
  device_category,
  churned
FROM `project-c7f272c8-dfe8-4632-94a.marketing_analytics.user_features_churn_v2`;