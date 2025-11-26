USE restaurant_analytics;

-- 1. Most ordered cuisines (by total order_items)
SELECT
    c.cuisine_name,
    COUNT(oi.id) AS total_items_ordered
FROM order_items oi
JOIN menu_items mi ON mi.item_id = oi.item_id
JOIN restaurants r ON r.restaurant_id = mi.restaurant_id
JOIN restaurant_cuisines rc ON rc.restaurant_id = r.restaurant_id
JOIN cuisines c ON c.cuisine_id = rc.cuisine_id
GROUP BY c.cuisine_id
ORDER BY total_items_ordered DESC;

-- 2. Top performing restaurants by revenue
SELECT
    r.restaurant_name,
    SUM(oi.quantity * oi.item_price_at_order) AS total_revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN restaurants r ON r.restaurant_id = o.restaurant_id
WHERE o.status = 'Delivered'
GROUP BY r.restaurant_id
ORDER BY total_revenue DESC;

-- 3. Average delivery time per city
SELECT
    r.city,
    AVG(TIMESTAMPDIFF(MINUTE, da.pickup_time, da.delivery_time)) AS avg_delivery_minutes
FROM delivery_assignments da
JOIN orders o ON o.order_id = da.order_id
JOIN restaurants r ON r.restaurant_id = o.restaurant_id
WHERE o.status = 'Delivered'
GROUP BY r.city
ORDER BY avg_delivery_minutes;

-- 4. Repeat customers (customers with >1 delivered order)
SELECT
    c.customer_name,
    COUNT(*) AS delivered_orders
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id
HAVING delivered_orders > 1
ORDER BY delivered_orders DESC;

-- 5. Impact of discounts on order value
SELECT
    CASE 
        WHEN o.discount_amount > 0 THEN 'Discounted'
        ELSE 'Non-Discounted'
    END AS discount_flag,
    AVG(oi.quantity * oi.item_price_at_order + o.delivery_fee - o.discount_amount) AS avg_order_value
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY discount_flag;

-- 6. Restaurant rating vs revenue (correlation-style report)
SELECT
    r.restaurant_name,
    AVG(rt.rating) AS avg_rating,
    SUM(oi.quantity * oi.item_price_at_order) AS total_revenue
FROM restaurants r
JOIN orders o ON o.restaurant_id = r.restaurant_id
JOIN order_items oi ON oi.order_id = o.order_id
LEFT JOIN ratings rt ON rt.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY r.restaurant_id
ORDER BY avg_rating DESC, total_revenue DESC;

-- 7. Best delivery partners by avg delivery time
SELECT
    dp.partner_name,
    COUNT(*) AS total_deliveries,
    AVG(TIMESTAMPDIFF(MINUTE, da.pickup_time, da.delivery_time)) AS avg_delivery_minutes
FROM delivery_assignments da
JOIN delivery_partners dp ON dp.partner_id = da.partner_id
JOIN orders o ON o.order_id = da.order_id
WHERE o.status = 'Delivered'
GROUP BY dp.partner_id
ORDER BY avg_delivery_minutes;
