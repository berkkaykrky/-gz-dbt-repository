SELECT 
m.*,
s.shipping_fee,
s.logcost,
s.ship_cost,
m.margin + s.shipping_fee - s.logcost - s.ship_cost AS operational_margin
FROM {{ref('int_orders_margin')}} m 
LEFT JOIN {{ref('stg_raw__ship')}} s 
ON m.orders_id = s.orders_id
ORDER BY orders_id DESC