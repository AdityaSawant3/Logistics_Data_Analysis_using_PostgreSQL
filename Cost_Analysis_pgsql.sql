SELECT * FROM deliveries LIMIT 5;

-- What is the average delivery cost per region?
SELECT
	region,
	PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY delivery_cost) AS avg
FROM deliveries
GROUP BY 1
ORDER BY 2;

SELECT
	region,
	ROUND(AVG(delivery_cost), 2) AS avg_delivery_cost
FROM deliveries
GROUP BY 1
ORDER BY 2;

-- Which delivery partner charges the highest average cost?
SELECT
	delivery_partner,
	ROUND(AVG(delivery_cost), 2) AS avg_delivery_cost
FROM deliveries
GROUP BY 1
ORDER BY 2 DESC;

-- Not an anwer to previous question just written this query for curosity.
SELECT
	delivery_partner,
	PERCENTILE_CONT(0.5) WITHIN GROUP(ORDER BY delivery_cost)AS p50th,
	PERCENTILE_CONT(0.9) WITHIN GROUP(ORDER BY delivery_cost)AS p90th
FROM deliveries
GROUP BY 1
ORDER BY 2, 3 DESC;

-- How does distance or weight influence the delivery cost?

-- i.) Distance
SELECT 
	CASE
		WHEN distance_km < 2 THEN '0-2 km'
		WHEN distance_km < 5 THEN '2-5 km'
		WHEN distance_km < 10 THEN '5-10 km'
		WHEN distance_km < 50 THEN '10-50 km'
		WHEN distance_km < 100 THEN '50-100 km'
		ELSE '100-200 km'
	END AS distance_range,
	ROUND(AVG(delivery_cost), 2) AS avg_delivery_cost
FROM deliveries
GROUP BY 1
ORDER BY 2 ASC;

-- ii.) Weight
SELECT
	CASE
		WHEN package_weight_kg < 5 THEN '0-5 kg'
		WHEN package_weight_kg < 10 THEN '5-10 kg'
		WHEN package_weight_kg < 20 THEN '10-20 kg'
		WHEN package_weight_kg < 30 THEN '20-30 kg'
		ELSE '30+ kg'
	END AS weight_in_kg,
	ROUND(AVG(delivery_cost), 2) AS avg_delivery_cost
FROM deliveries
GROUP BY 1
ORDER BY 2;
-- Note: This questions are mostly answerd by the python or power bi (visulization based answer).

-- Are delayed deliveries more expensive than on-time ones?
SELECT 
	delayed,
	ROUND(AVG(delivery_cost), 2) AS avg_delivery_cost
FROM deliveries
GROUP BY delayed
ORDER BY avg_delivery_cost DESC;
-- Observations: Yes, delayed deliveries are more likly to me the expensive products.

-- Which overall package type is more expensive?
SELECT
	package_type,
	ROUND(AVG(delivery_cost), 2) AS avg_delivery_cost
FROM deliveries
GROUP BY package_type
ORDER BY avg_delivery_cost DESC;