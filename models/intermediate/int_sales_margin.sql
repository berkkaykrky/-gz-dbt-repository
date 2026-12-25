select
s.*,
ROUND(p.purchase_price * s.quantity,2) AS purchase_cost,
ROUND(s.revenue - (p.purchase_price * s.quantity),2) AS margin,
from {{ ref('stg_raw__sales') }} s
LEFT JOIN {{ref('stg_raw__product')}} p 
ON s.product_id = p.products_id



