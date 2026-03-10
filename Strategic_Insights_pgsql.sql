SELECT * FROM deliveries LIMIT 10;

-- Can we predict delivery delay based on distance, weight, weather, and vehicle type?
SELECT 
	weather_condition,
	vehicle_type,
	COUNT(*) AS total_deliveries,
	SUM(CASE WHEN delayed = 'yes' THEN 1 ELSE 0 END) AS total_delays,
	ROUND(SUM(CASE WHEN delayed = 'yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delay_percentage
FROM deliveries
GROUP BY weather_condition, vehicle_type
ORDER BY delay_percentage DESC;

-- Which combination of delivery partner + vehicle type is most cost-efficient?
SELECT 
    delivery_partner,
    vehicle_type,
    ROUND(AVG(delivery_cost / distance_km), 2) AS avg_cost_per_km
FROM deliveries
GROUP BY delivery_partner, vehicle_type
ORDER BY avg_cost_per_km ASC;