-- ============================================
-- 01_exploration.sql
-- Basic exploration queries
-- ============================================

-- View few sample rows
SELECT * FROM orders LIMIT 20;

-- Count total orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- Date range of dataset
SELECT MIN(order_time) AS start_date,
       MAX(order_time) AS end_date
FROM orders;

-- Number of riders involved
SELECT COUNT(DISTINCT rider_id) AS distinct_riders
FROM orders;

-- Zones count
SELECT COUNT(DISTINCT zone_id) AS distinct_zones
FROM orders;

-- Traffic distribution
SELECT traffic_index, COUNT(*) AS order_count
FROM orders
GROUP BY traffic_index
ORDER BY traffic_index;
