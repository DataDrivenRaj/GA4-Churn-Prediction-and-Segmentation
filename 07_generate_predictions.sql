 CREATE OR REPLACE TABLE `project-c7f272c8-dfe8-4632-94a.marketing_analytics.churn_predictions` AS
SELECT 
  user_pseudo_id,
  churned,
  predicted_churned,
  predicted_churned_probs[OFFSET(0)].prob AS churn_probability
FROM ML.PREDICT(MODEL `project-c7f272c8-dfe8-4632-94a.marketing_analytics.churn_prediction_model_v2`,
  (SELECT * FROM `project-c7f272c8-dfe8-4632-94a.marketing_analytics.user_features_churn_v2`));