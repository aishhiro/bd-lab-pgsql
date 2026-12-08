SELECT
    a.model ->> 'en' AS airplane_model,
    s.fare_conditions,
    COUNT(*) AS seats_count
FROM bookings.seats AS s
JOIN bookings.airplanes_data AS a
  ON a.airplane_code = s.airplane_code
GROUP BY a.model ->> 'en', s.fare_conditions
ORDER BY airplane_model, s.fare_conditions;
