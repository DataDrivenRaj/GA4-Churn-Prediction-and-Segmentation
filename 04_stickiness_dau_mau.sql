 with daily_activity as (
select 
DATE(event_ts) AS event_date, 
count (DISTINCT user_pseudo_id) as DAU,
COUNTIF(event_name = 'purchase') daily_purchase
FROM `project-c7f272c8-dfe8-4632-94a.marketing_analytics.user_base`
GROUP BY event_date
), 
monthly_activity as ( 
  select 
DATE_TRUNC (DATE(event_ts), Month) AS Month ,
count (DISTINCT user_pseudo_id) as MAU,
 FROM `project-c7f272c8-dfe8-4632-94a.marketing_analytics.user_base`
GROUP BY Month

)

select 
d.event_date,
d.dau,
m.mau,
round(SAFE_DiVIDE(d.dau, m.mau)*100,2) as dau_mau_ratio_pct,
d.daily_purchase
from daily_activity d 
left join monthly_activity m 
on DATE_TRUNC(d.event_date, MONTH) = m.Month
order by d.event_date;