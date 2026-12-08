SELECT
    r.departure_airport,
    r.arrival_airport,
    COUNT(*) AS segments_count,
    MIN(s.price) AS min_price,
    MAX(s.price) AS max_price,
    AVG(s.price) AS avg_price,
    SUM(s.price) AS total_revenue
FROM bookings.segments AS s
JOIN bookings.flights AS f
  ON f.flight_id = s.flight_id
JOIN bookings.routes AS r
  ON r.route_no = f.route_no
GROUP BY r.departure_airport, r.arrival_airport
HAVING COUNT(*) > 100;
