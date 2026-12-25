 

    SELECT 
        adwords_primary_key as primary_key,
        date_date,
        paid_source,
        campaign_key,
        campaign_name,
        ads_cost,
        impression,
        click
    FROM {{ref('stg_raw__adwords')}}

UNION ALL

    SELECT 
        bing_primary_key as primary_key,
        date_date,
        paid_source,
        campaign_key,
        campaign_name,
        ads_cost,
        impression,
        click
    FROM {{ref('stg_raw__bing')}}

UNION ALL
    
    SELECT 
        criteo_primary_key as primary_key,
        date_date,
        paid_source,
        campaign_key,
        campaign_name,
        ads_cost,
        impression,
        click
    FROM {{ref('stg_raw__criteo')}}

UNION ALL

    SELECT 
        facebook_primary_key as primary_key,
        date_date,
        paid_source,
        campaign_key,
        campaign_name,
        ads_cost,
        impression,
        click
    FROM {{ref('stg_raw__facebook')}}
