-- ============================================
-- 05_weather_traffic.sql
-- Analyze weather and traffic impact on cost and SLA
-- ============================================

-- Cost vs weather severity
SELECT weather_severity,
       AVG(base_cost + incentive_cost) AS avg_cost
FROM orders
GROUP BY weather_severity
ORDER BY weather_severity DESC;

-- SLA breach vs weather
SELECT weather_severity,
    AVG(
        CASE 
            WHEN EXTRACT(EPOCH FROM (delivery_time - order_time)) / 60 > promised_sla 
            THEN 1 ELSE 0 
        END
    ) AS sla_breach_rate
FROM orders
GROUP BY weather_severity
ORDER BY sla_breach_rate DESC;

-- SLA vs traffic
SELECT traffic_index,
    AVG(
        CASE 
            WHEN EXTRACT(EPOCH FROM (delivery_time - order_time)) / 60 > promised_sla 
            THEN 1 ELSE 0 
        END
    ) AS sla_breach_rate
FROM orders
GROUP BY traffic_index
ORDER BY sla_breach_rate DESC;

-- Combined impact (weather + traffic)
SELECT weather_severity, traffic_index,
       AVG(base_cost + incentive_cost) AS avg_cost,
       AVG(
           CASE 
              WHEN EXTRACT(EPOCH FROM (delivery_time - order_time)) / 60 > promised_sla 
              THEN 1 ELSE 0 
           END
       ) AS breach_rate
FROM orders
GROUP BY weather_severity, traffic_index
ORDER BY breach_rate DESC, avg_cost DESC;
