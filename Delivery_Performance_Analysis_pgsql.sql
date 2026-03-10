SELECT * FROM deliveries
LIMIT 10;

-- Which delivery partner has the highest on-time delivery rate?
SELECT 
	delivery_partner, 
	ROUND(COUNT(CASE WHEN delayed = 'no' THEN 1 END) * 100.0 / COUNT(*), 2) AS on_time_rate
FROM deliveries
GROUP BY delivery_partner
ORDER BY on_time_rate DESC;
-- OBSERVATION: delhivery, fedex, dhl has more highest on-time delivery rate.

-- What is the average delay per region?
SELECT 
	region,
	ROUND(COUNT(CASE WHEN delayed = 'yes' THEN 1 END) * 100.0 / COUNT(*), 2) AS avg_delay_percent
FROM deliveries
GROUP BY region
ORDER BY avg_delay_percent DESC;
-- OBSERVATION: central us is the region which is more delayed.

-- Which vehicle type delivers fastest on average?
SELECT 
	vehicle_type,
	AVG(delivery_time_hours - expected_time_hours) AS avg_delivery_time
FROM deliveries
GROUP BY vehicle_type
ORDER BY avg_delivery_time ASC;
-- Note: delivery_time_hours & expected_time_hours data is not proper. Output is wrong.

-- Does the package weight or distance affect delivery delays?
SELECT
	delayed,
	ROUND(AVG(package_weight_kg), 2) AS avg_weight_in_kg,
	ROUND(AVG(distance_km), 2) AS avg_distance_in_km
FROM deliveries
GROUP BY 1
ORDER BY 3 DESC;

SELECT
	CORR(package_weight_kg, CASE WHEN delayed = 'yes' THEN 1 ELSE 0 END) AS weight_corr,
	CORR(distance_km, CASE WHEN delayed = 'yes' THEN 1 ELSE 0 END) AS distance_corr
FROM deliveries;

SELECT CORR(package_weight_kg, distance_km)
FROM deliveries;

-- OBSERVATION: Output which is very close to 0. This means there is no linear relationship between these two attributes.
-- Heavier packages aren’t necessarily being sent farther, and lighter packages aren’t necessarily sent shorter distances.

-- What percentage of deliveries are same day vs standard?
SELECT 
	ROUND(SUM(CASE WHEN delivery_mode = 'same day' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS same_day_delivery_percentage,
	ROUND(SUM(CASE WHEN delivery_mode = 'standard' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS standard_delivery_percentage
FROM deliveries;

-- Longest delivery by delivery_partner.
SELECT 
	delivery_partner,
	MAX(distance_km) AS longest_distance_in_km
FROM deliveries
GROUP BY delivery_partner
ORDER BY longest_distance_in_km DESC;

-- Delivery partner uses which type of vehicle and how many.
SELECT 
	delivery_partner,
	vehicle_type,
	COUNT(vehicle_type) AS total_vehicles
FROM deliveries
GROUP BY 1, 2
ORDER BY 3 DESC;

-- Average ratings per delivery partner.
SELECT
	delivery_partner,
	ROUND(AVG(delivery_rating), 2) AS avg_delivery_rating
FROM deliveries
GROUP BY delivery_partner
ORDER BY avg_delivery_rating DESC;

SELECT
	delivery_partner,
	delivery_rating,
	COUNT(delivery_rating) AS total_ratings
FROM deliveries
WHERE delivery_rating = 5
GROUP BY 1, 2
ORDER BY 3 DESC;

SELECT
	delivery_partner,
	delivery_rating,
	COUNT(delivery_rating) AS total_ratings
FROM deliveries
GROUP BY 1, 2
ORDER BY 2 ASC;

-- Does weather conditions causes delayed deliveries?
SELECT 
	weather_condition,
	delayed,
	count(CASE WHEN delayed = 'yes' THEN 1 END) AS delayed_yes,
	count(CASE WHEN delayed = 'no' THEN 1 END) AS delayed_no
FROM deliveries
WHERE weather_condition = 'stormy'
GROUP BY weather_condition, delayed
ORDER BY delayed_yes, delayed_no DESC;

SELECT COUNT(*) FROM deliveries
WHERE weather_condition = 'stormy';
-- Note: to verify the results are correct or not.

-- Answer
SELECT
	weather_condition,
	COUNT(*) AS total_deliveries,
	COUNT(CASE WHEN delayed = 'yes' THEN 1 END) AS delayed_deliveries,
	ROUND(COUNT(CASE WHEN delayed = 'yes' THEN 1 END) * 100.0 / COUNT(*), 2) AS percentage_of_delayed_deliveries
FROM deliveries
GROUP BY weather_condition
ORDER BY percentage_of_delayed_deliveries DESC;