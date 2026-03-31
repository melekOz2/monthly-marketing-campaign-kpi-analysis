# Monthly Campaign Performance Analysis

This SQL project analyzes monthly digital advertising campaign performance by combining Facebook Ads and Google Ads data.

## Project Overview
The analysis includes:
- Combining Facebook Ads and Google Ads data using CTEs
- Using `LEFT JOIN` and `UNION ALL` to prepare a unified dataset
- Extracting `utm_campaign` values from URL parameters
- Aggregating campaign performance on a monthly basis
- Calculating key marketing KPIs:
  - CTR
  - CPC
  - CPM
  - ROMI
- Comparing KPI changes month-over-month using window functions (`LAG`)

## Dataset Fields
The project works with the following marketing metrics:
- `ad_date`
- `url_parameters`
- `spend`
- `impressions`
- `reach`
- `clicks`
- `leads`
- `value`

## SQL Concepts Used
- CTEs
- LEFT JOIN
- UNION ALL
- COALESCE
- CASE WHEN
- DATE_TRUNC
- SUBSTRING / text extraction
- Aggregate Functions (`SUM`)
- Window Functions (`LAG`)
- NULLIF
- ROUND

## Output Metrics
The final output includes:
- `ad_month`
- `utm_campaign`
- `total_cost`
- `number_of_impressions`
- `total_reach`
- `number_of_clicks`
- `total_leads`
- `conversion_value`
- `CTR`
- `CPC`
- `CPM`
- `ROMI`
- Month-over-month percentage changes for selected KPIs

## Project Screenshot
<img width="1081" height="809" alt="image" src="https://github.com/user-attachments/assets/f2bdcb4f-be85-4bf1-8d26-e9c1cac29939" />


## Tools
- PostgreSQL
- DBeaver
- GitHub

## Author
**Melike Emine Özyavuz**
