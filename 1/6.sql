SELECT a.model AS airplane_model,
       s.fare_conditions,
       COUNT(*) AS seats_count
FROM seats s
JOIN airplanes_data a ON a.airplane_code = s.aircraft_code
GROUP BY a.model, s.fare_conditions
ORDER BY a.model, s.fare_conditions;
