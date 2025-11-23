-- ============================================
-- 03_sla_analysis.sql
-- SLA breach analysis and prediction-related SQL
-- ============================================

-- Calculate SLA delay and SLA breach
SELECT order_id,
       order_time,
       delivery_time,
       promised_sla,
       EXTRACT(EPOCH FROM (delivery_time - order_time)) / 60 AS actual_sla,
       CASE 
         WHEN EXTRACT(EPOCH FROM (delivery_time - order_time)) / 60 > promised_sla 
         THEN 1 ELSE 0 
       END AS sla_breach
FROM orders;

-- SLA breach rate (overall)
SELECT 
    AVG(
        CASE 
            WHEN EXTRACT(EPOCH FROM (delivery_time - order_time)) / 60 > promised_sla 
            THEN 1 ELSE 0 
        END
    ) AS sla_breach_rate
FROM orders;

-- SLA breach by zone
SELECT zone_id,
    AVG(
        CASE 
            WHEN EXTRACT(EPOCH FROM (delivery_time - order_time)) / 60 > promised_sla 
            THEN 1 ELSE 0 
        END
    ) AS breach_rate
FROM orders
GROUP BY zone_id
ORDER BY breach_rate DESC;

-- SLA breach by hour of day
SELECT EXTRACT(HOUR FROM order_time) AS hour,
    AVG(
        CASE 
            WHEN EXTRACT(EPOCH FROM (delivery_time - order_time)) / 60 > promised_sla 
            THEN 1 ELSE 0 
        END
    ) AS breach_rate
FROM orders
GROUP BY hour
ORDER BY hour;

-- SLA breach by traffic level
SELECT traffic_index,
    AVG(
        CASE 
            WHEN EXTRACT(EPOCH FROM (delivery_time - order_time)) / 60 > promised_sla 
            THEN 1 ELSE 0 
        END
    ) AS breach_rate
FROM orders
GROUP BY traffic_index
ORDER BY breach_rate DESC;
