-- ============================================
-- 02_cost_analysis.sql
-- Cost metrics and cost optimization analysis
-- ============================================

-- Cost per order
SELECT order_id,
       base_cost + incentive_cost AS total_cost
FROM orders;

-- Average cost per zone
SELECT zone_id,
       AVG(base_cost + incentive_cost) AS avg_cost
FROM orders
GROUP BY zone_id
ORDER BY avg_cost DESC;

-- Cost by hour of day
SELECT EXTRACT(HOUR FROM order_time) AS hour,
       AVG(base_cost + incentive_cost) AS avg_cost
FROM orders
GROUP BY hour
ORDER BY hour;

-- Cost distribution (min / max / avg)
SELECT 
    MIN(base_cost + incentive_cost) AS min_cost,
    AVG(base_cost + incentive_cost) AS avg_cost,
    MAX(base_cost + incentive_cost) AS max_cost
FROM orders;

-- Cost vs distance
SELECT 
    ROUND(distance_km) AS distance_bucket,
    AVG(base_cost + incentive_cost) AS avg_cost
FROM orders
GROUP BY distance_bucket
ORDER BY distance_bucket;

-- Top 10 most expensive orders
SELECT order_id, zone_id, rider_id,
       base_cost, incentive_cost,
       (base_cost + incentive_cost) AS total_cost
FROM orders
ORDER BY total_cost DESC
LIMIT 10;
