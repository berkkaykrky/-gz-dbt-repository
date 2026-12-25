SELECT 
c.date_date as date,
f.operational_margin,
ROUND(f.operational_margin - c.ads_cost,2) as ads_margin,
f.avg_basket,
c.ads_cost,
c.ads_impression,
c.ads_clicks,
f.quantity,
f.revenue,
f.purchase_cost,
f.margin,
f.shipping_fee,
f.logcost,
f.ship_Cost
FROM {{ref('int_campaigns_day')}} c
LEFT JOIN {{ref('finance_days')}} f 
ON c.date_date = f.date_date