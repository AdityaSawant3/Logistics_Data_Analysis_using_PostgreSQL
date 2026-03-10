SELECT * FROM deliveries LIMIT 5;

-- What is the average delivery rating per delivery partner?
SELECT
	delivery_partner,
	ROUND(AVG(delivery_rating), 2) AS avg_delivery_rating
FROM deliveries
GROUP BY delivery_partner
ORDER BY avg_delivery_rating DESC;

-- Do delayed deliveries have lower ratings on average?
SELECT
	delayed,
	ROUND(AVG(delivery_rating), 2) AS avg_delivery_rating
FROM deliveries
GROUP BY delayed
ORDER BY avg_delivery_rating DESC;
-- Observation: Yes — delayed deliveries have significantly lower ratings on average.

-- Does delivery mode also affects delivery ratings?
SELECT
	delivery_mode,
	ROUND(AVG(delivery_rating), 2) AS avg_delivery_rating
FROM deliveries
GROUP BY delivery_mode
ORDER BY avg_delivery_rating DESC;
-- Observation: "standard" & "two day" are generally preferred by the public.