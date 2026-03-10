SELECT * FROM deliveries LIMIT 10;

-- Which regions have the most delayed deliveries?
SELECT 
	region,
	COUNT(*) AS total_deliveries,
	SUM(CASE WHEN delayed = 'yes' THEN 1 ELSE 0 END) AS delay_percentage
FROM deliveries
GROUP BY region
ORDER BY delay_percentage DESC;

-- Delay percentage per region.
SELECT 
	region,
	COUNT(*) AS total_deliveries,
	ROUND(SUM(CASE WHEN delayed = 'yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delay_percentage
FROM deliveries
GROUP BY region
ORDER BY delay_percentage DESC;

-- Which package types are more prone to delays?
SELECT 
	package_type,
	COUNT(*) AS total_product_deliveries,
	ROUND(SUM(CASE WHEN delayed = 'yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delay_percentage
FROM deliveries
GROUP BY package_type
ORDER BY delay_percentage DESC;

-- Which weather conditions (rain, snow, clear) affect delivery delay?
SELECT
	weather_condition,
	COUNT(*) AS total_deliveries,
	ROUND(SUM(CASE WHEN delayed = 'yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delay_percentage
FROM deliveries
GROUP BY weather_condition
HAVING ROUND(SUM(CASE WHEN delayed = 'yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) > 30
ORDER BY delay_percentage DESC;

-- Are certain vehicle types better for long-distance deliveries?
SELECT
	vehicle_type,
	ROUND(SUM(CASE WHEN delayed = 'yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delay_percentage
FROM deliveries
WHERE distance_km > 150
GROUP BY vehicle_type
ORDER BY delay_percentage DESC;