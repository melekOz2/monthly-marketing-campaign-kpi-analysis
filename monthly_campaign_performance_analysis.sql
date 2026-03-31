with facebook_cte as
(
select 
f.ad_date,
coalesce (f.url_parameters, ' ') as url_parameters,
coalesce(f.spend,0) as spend,
coalesce(f.impressions,0) as impressions,
coalesce(f.reach,0) as reach,
coalesce(f.clicks,0) as clicks,
coalesce(f.leads,0) as leads,
coalesce(f.value,0) as value
  FROM facebook_ads_basic_daily f
  left join facebook_adset fa
    on f.adset_id = fa.adset_id
  left join facebook_campaign fc
    on f.campaign_id = fc.campaign_id
  
), 

google_cte as (
select 
g.ad_date,
coalesce (g.url_parameters, ' ') as url_parameters,
coalesce(g.spend,0) as spend,
coalesce(g.impressions,0) as impressions,
coalesce(g.reach,0) as reach,
coalesce(g.clicks,0) as clicks,
coalesce (g.leads,0) as leads,
coalesce(g.value,0) as value
  FROM google_ads_basic_daily g
),

all_data as (
select * from facebook_cte
union all
select * from google_cte
),

monthly_data as (
select 
date_trunc('month', ad_date)::date as ad_month,
case
	when lower(substring(url_parameters from 'utm_campaign=([^&]+)')) = 'nan' then null
	else lower(substring(url_parameters from 'utm_campaign=([^&]+)')) 
end as utm_campaign,
sum(spend) as total_cost,
sum(impressions) as number_of_impressions,
sum(reach) as total_reach,
sum(clicks) as number_of_clicks,
sum(leads) as total_leads,
sum(value) as conversion_value,
case
	when sum(impressions) = 0 then 0
else round(sum(clicks)::numeric / sum(impressions) * 100, 2)
end as ctr,
case
	when sum(clicks) = 0 then 0 
	else round(sum(spend)::numeric / sum(clicks), 2)
end as cpc,
case
	when sum(impressions) = 0 then 0
	else round(sum(spend)::numeric /  sum(impressions) * 1000, 2)
end as cpm,
case
	when sum(spend) = 0 then 0
	else round((sum(value) - sum(spend))::numeric / sum(spend) * 100, 2)
end as romi
from all_data
group by 
date_trunc('month', ad_date)::date,
case
	when lower(substring(url_parameters from 'utm_campaign=([^&]+)')) = 'nan' then null
	else lower(substring(url_parameters from 'utm_campaign=([^&]+)')) 
	end
	)
select 
ad_month,
utm_campaign,
total_cost,
number_of_impressions,
total_reach,
number_of_clicks,
total_leads,
conversion_value,
ctr,
cpc,
cpm,
romi,
round
(
     (cpm - lag(cpm) over (partition by utm_campaign order by ad_month))
     / nullif(lag(cpm) over (partition by utm_campaign order by ad_month), 0) * 100,
     2
) as cpm_diff_percent,
round
(
    (ctr - lag(ctr) over (partition by utm_campaign order by ad_month))
    / nullif(lag(ctr) over (partition by utm_campaign order by ad_month), 0) * 100,
    2
) as ctr_diff_percent,
round
(
    (romi - lag(romi) over (partition by utm_campaign order by ad_month))
    / nullif(lag(romi) over (partition by utm_campaign order by ad_month), 0) * 100,
    2
) as romi_diff_percent
from monthly_data
order by ad_month, utm_campaign;
 
