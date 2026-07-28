 CREATE OR REPLACE TABLE `project-c7f272c8-dfe8-4632-94a.marketing_analytics.high_risk_users` as 
select 
p.user_pseudo_id as user_id_from_predi,
p.churn_probability,
f.*
from `project-c7f272c8-dfe8-4632-94a.marketing_analytics.churn_predictions` p 
join `project-c7f272c8-dfe8-4632-94a.marketing_analytics.user_features_churn_v2` f 
on p.user_pseudo_id = f.user_pseudo_id
where p.churn_probability > 0.6;