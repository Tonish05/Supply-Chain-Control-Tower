# bonus for excel n power bi

CREATE OR REPLACE VIEW vw_control_tower_orders AS
SELECT 
    o.order_id,
    o.order_date,
    o.channel,
    o.region,
    o.partner_3pl,
    o.qty_ordered,
    o.qty_shipped,
    o.promised_date,
    o.actual_delivery_date,
    DATEDIFF(o.actual_delivery_date, o.promised_date) AS delay_days,
    o.status,
    p.sku_id,
    p.product_name,
    p.category,
    p.unit_cost_inr,
    p.mrp_inr,
    (o.qty_shipped * p.mrp_inr) AS revenue_inr,
    s.supplier_name,
    s.avg_lead_time_days
FROM orders o
JOIN products p ON o.sku_id = p.sku_id
JOIN suppliers s ON p.supplier_id = s.supplier_id;