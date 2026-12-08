SELECT
    r.route_no,
    r.departure_airport,
    r.arrival_airport,
    r.airplane_code,
    a.model ->> 'en' AS airplane_model
FROM bookings.routes AS r
JOIN bookings.airplanes_data AS a
  ON a.airplane_code = r.airplane_code;
