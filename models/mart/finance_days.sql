{{config(materialized='table')}}

SELECT 
date_date,
COUNT(DISTINCT orders_id) AS nb_transactions,
SUM(quantity) AS quantity,
ROUND(SUM(revenue) / NULLIF(COUNT(DISTINCT orders_id),0),2) AS avg_basket,
ROUND(SUM(revenue),2) AS revenue,
ROUND(SUM(purchase_cost),2) AS purchase_cost,
ROUND(SUM(margin),2) AS margin,
ROUND(SUM(shipping_fee),2) AS shipping_fee,
ROUND(SUM(logcost),2) AS logcost,
ROUND(SUM(ship_cost),2) AS ship_cost,
ROUND(SUM(operational_margin),2) AS operational_margin
FROM {{ ref('int_orders_operational') }}
GROUP BY date_date

