SELECT 
source, 
medium,
COUNT(DISTINCT user_pseudo_id) as total_customers,
SUM(purchase_revenue) AS total_revenue,
AVG(purchase_revenue) AS revenue_per_user,
FROM `project-c7f272c8-dfe8-4632-94a.marketing_analytics.user_base`
GROUP BY source, medium
ORDER BY total_revenue DESC
LIMIT 15;