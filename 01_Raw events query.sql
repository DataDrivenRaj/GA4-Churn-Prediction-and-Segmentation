CREATE OR REPLACE  TABLE `project-c7f272c8-dfe8-4632-94a.marketing_analytics.user_base` as  
with raw_events as ( 
select 
user_pseudo_id,
TIMESTAMP_MICROS(event_timestamp) as event_ts, 
DATE(TIMESTAMP_MICROS(event_timestamp)) as event_date,
event_name,
traffic_source.source,
traffic_source.medium,
device.category as device_category,
ecommerce.purchase_revenue,
(select value.int_value from unnest(event_params) where key ='engagement_time_msec')AS engagement_time_msec
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`) 

select * from raw_events 