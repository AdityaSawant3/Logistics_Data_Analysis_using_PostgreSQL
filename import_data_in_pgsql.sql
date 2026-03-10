-- Import data.
DROP TABLE IF EXISTS deliveries;

CREATE TABLE deliveries (
    delivery_id NUMERIC,
    delivery_partner VARCHAR(50),
    package_type VARCHAR(100),
    vehicle_type VARCHAR(20),
    delivery_mode VARCHAR(20),
    region VARCHAR(20),
    weather_condition VARCHAR(50),
    distance_km NUMERIC,
    package_weight_kg NUMERIC(10,2),
    delivery_time_hours TIMESTAMP,
    expected_time_hours TIMESTAMP,
    delayed VARCHAR(5),
    delivery_status VARCHAR(20),
    delivery_rating INT,
    delivery_cost NUMERIC(12,4)
);

SELECT * FROM deliveries;

-- Your file path.
\copy deliveries
FROM 'C:/Users/....Delivery_Logistics.csv'
DELIMITER ','
CSV HEADER;

