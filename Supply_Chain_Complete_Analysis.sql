USE supplychain360;
-- BR-01 Sales & Demand Analysis
-- Which products generate the highest sales revenue and sales volume?
SELECT
p.product_id,p.product_name,s.sale_currency,
SUM(s.qty) AS sales_quantity,
ROUND(SUM(s.qty * s.unit_price * (1 - s.discount_rate)), 2) AS total_revenue
FROM product p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id,p.product_name,s.sale_currency
ORDER BY s.sale_currency,total_revenue DESC;

--  Does the highest sales quantity product also generate the highest revenue?
SELECT
p.product_id,p.product_name,s.sale_currency,
SUM(s.qty) AS sales_quantity,
ROUND(SUM(s.qty * s.unit_price * (1 - s.discount_rate)), 2) AS total_revenue
FROM product p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id,p.product_name,s.sale_currency
ORDER BY s.sale_currency,sales_quantity DESC;

-- How does product demand change across months?
SELECT
DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
sale_currency,
SUM(qty) AS total_quantity,
ROUND(SUM(qty * unit_price * (1 - discount_rate)), 2) AS total_revenue
FROM sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m'),sale_currency
ORDER BY sale_currency,sales_month;

-- Which sales channels generate the highest revenue?
SELECT
sc.channel_name,s.sale_currency,
SUM(s.qty) AS total_quantity,
ROUND(SUM(s.qty * s.unit_price * (1 - s.discount_rate)), 2) AS total_revenue
FROM sales s
INNER JOIN sales_channel sc ON s.channel_id = sc.channel_id
GROUP BY sc.channel_name,s.sale_currency
ORDER BY s.sale_currency,total_revenue DESC;

-- BR-02 Inventory Analysis
-- Which products experience the highest stockout days?
SELECT
p.product_id,p.product_name,
COUNT(*) AS total_observed_days,
SUM(CASE WHEN d.on_hand_qty = 0 THEN 1 ELSE 0 END) AS stockout_days,
ROUND(SUM(CASE WHEN d.on_hand_qty = 0 THEN 1 ELSE 0 END) / COUNT(*) * 100,2) AS stockout_pct
FROM product p
INNER JOIN daily_stock d ON p.product_id = d.product_id
GROUP BY p.product_id,p.product_name
ORDER BY stockout_days DESC;

-- Which products maintain high inventory despite relatively low sales?
WITH inventory_summary AS (
SELECT
p.product_id,p.product_name,
AVG(d.on_hand_qty) AS avg_inventory
FROM product p
INNER JOIN daily_stock d ON p.product_id = d.product_id
GROUP BY p.product_id,p.product_name
),
sales_summary AS (
SELECT
p.product_id,p.product_name,
SUM(s.qty) AS total_sales
FROM product p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
)
SELECT
i.product_id,i.product_name,
ROUND(i.avg_inventory, 2) AS avg_inventory,s.total_sales
FROM inventory_summary i
INNER JOIN sales_summary s ON i.product_id = s.product_id
ORDER BY i.avg_inventory DESC,s.total_sales ASC;

--  Is available inventory sufficient to support product demand?
WITH inventory_summary AS (
SELECT
product_id,
AVG(on_hand_qty) AS avg_inventory
FROM daily_stock
GROUP BY product_id
),
sales_summary AS (
SELECT
product_id,
SUM(qty) AS annual_sales_quantity
FROM sales
GROUP BY product_id
)
SELECT
p.product_id,p.product_name,
ROUND(i.avg_inventory, 2) AS avg_inventory,
s.annual_sales_quantity,
ROUND(s.annual_sales_quantity / 365, 2) AS avg_daily_sales,
ROUND(i.avg_inventory /NULLIF(s.annual_sales_quantity / 365, 0),2) AS inventory_coverage_days
FROM product p
INNER JOIN inventory_summary i ON p.product_id = i.product_id
INNER JOIN sales_summary s ON p.product_id = s.product_id
ORDER BY inventory_coverage_days ASC;

-- BR-03 Procurement Analysis
-- What is the total procurement expenditure and quantity ordered?
SELECT
    SUM(qty_ordered) AS total_quantity_ordered,
    SUM(qty_received) AS total_quantity_received,
    ROUND(SUM(qty_received * unit_cost), 2) AS procurement_spend,
    ROUND(SUM(qty_received * unit_cost) /NULLIF(SUM(qty_received), 0), 2) AS avg_unit_cost,
    ROUND(SUM(qty_received)/nullif(SUM(qty_ordered),0)*100,2) as recevied_pct
FROM purchasing;

-- Which products have the highest procurement shortfalls?
select 
p.product_id,p.product_name,
sum(qty_received) as quantity_received,
sum(qty_ordered) as quantity_ordered,
sum(qty_ordered)-sum(qty_received) as procurement_shortfall 
from purchasing ps 
inner join product p on ps.product_id = p.product_id 
group by p.product_id,p.product_name
order by procurement_shortfall desc;

-- BR-04 Supplier Performance Analysis
-- How do different suppliers compare in terms of purchasing costs for the same products?
select 
p.product_id,p.product_name,s.supplier_name,
sum(qty_received) as total_quantity_received,
sum(qty_received*unit_cost) as total_procurement_value,
round(sum(qty_received*unit_cost)/nullif(sum(qty_received),0),2) as weighted_avg_unit_cost
from product p 
inner join purchasing ps on p.product_id = ps.product_id 
inner join supplier s on ps.supplier_id = s.supplier_id 
group by p.product_id,p.product_name,s.supplier_name;

-- Which suppliers account for the highest procurement value?
select 
s.supplier_name,
sum(ps.qty_received) as total_quantity_received,
sum(ps.qty_received*unit_cost) as procurement_value,
round(sum(ps.qty_received*ps.unit_cost)/
(select sum(qty_received*unit_cost) from purchasing)
*100,2) as cnt_pct
from supplier s 
inner join purchasing ps on s.supplier_id = ps.supplier_id 
group by s.supplier_name;

-- Which suppliers have the highest order fulfillment percentage?
select 
s.supplier_name,
sum(ps.qty_ordered) as quantity_ordered,
sum(ps.qty_received) as quantity_received,
sum(ps.qty_ordered)-sum(ps.qty_received) as pemding_quantity,
round(sum(ps.qty_received)/sum(ps.qty_ordered)*100,2) as fulfillment_pct 
from supplier s 
inner join purchasing ps on s.supplier_id = ps.supplier_id 
group by s.supplier_name;

-- BR-05 Logistics Analysis
-- Which transportation routes have the highest shipment costs?
select 
route_id,origin_city,destination_city,
sum(shipment_cost) as total_shipment_cost 
from supply_route
group by route_id,origin_city,destination_city
order by total_shipment_cost desc;

-- Which routes have the longest average lead times?
select 
route_id,origin_city,destination_city,
round(avg(lead_time_mean_days),2) as avg_days
from supply_route 
group by route_id,origin_city,destination_city
order by avg_days desc;

-- Which routes provide better cost efficiency relative to transportation time?
select 
route_id,origin_city,destination_city,shipment_cost,
round(shipment_cost/nullif(lead_time_mean_days,0),2) as cost_per_leadtime_day
from supply_route
order by cost_per_leadtime_day asc;