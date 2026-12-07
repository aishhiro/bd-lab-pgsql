SELECT f.departure_airport,
       f.arrival_airport,
       COUNT(*) AS segments_count,
       MIN(s.price) AS min_price,
       MAX(s.price) AS max_price,
       AVG(s.price) AS avg_price,
       SUM(s.price) AS total_revenue
FROM segments s
JOIN flights f ON f.flight_id = s.flight_id
GROUP BY f.departure_airport, f.arrival_airport
HAVING COUNT(*) > 100;
