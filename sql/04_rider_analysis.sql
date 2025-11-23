-- ============================================
-- 04_rider_analysis.sql
-- Rider performance, utilization, and cost impact
-- ============================================

-- Join riders with orders
SELECT 
    o.order_id, o.zone_id, o.rider_id,
    r.login_minutes, r.active_minutes, r.utilization
FROM orders o
JOIN riders r ON o.rider_id = r.rider_id;

-- Rider utilization buckets
SELECT 
    rider_id,
    utilization,
    CASE 
        WHEN utilization < 0.40 THEN 'Low'
        WHEN utilization < 0.70 THEN 'Medium'
        ELSE 'High'
    END AS utilization_bucket
FROM riders;

-- Cost impact of utilization
SELECT 
    CASE 
        WHEN r.utilization < 0.40 THEN 'Low'
        WHEN r.utilization < 0.70 THEN 'Medium'
        ELSE 'High'
    END AS utilization_bucket,
    AVG(o.base_cost + o.incentive_cost) AS avg_cost
FROM orders o
JOIN riders r ON o.rider_id = r.rider_id
GROUP BY utilization_bucket
ORDER BY avg_cost DESC;

-- Most active riders
SELECT rider_id,
       COUNT(order_id) AS orders_handled,
       AVG(utilization) AS avg_utilization
FROM orders o
JOIN riders r ON o.rider_id = r.rider_id
GROUP BY rider_id
ORDER BY orders_handled DESC
LIMIT 10;
