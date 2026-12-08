
SELECT
    t.passenger_id,
    t.passenger_name,
    COUNT(*) AS segments_count,
    COUNT(DISTINCT s.fare_conditions) AS classes_count
FROM bookings.tickets AS t
JOIN bookings.segments AS s
  ON s.ticket_no = t.ticket_no
GROUP BY t.passenger_id, t.passenger_name
HAVING COUNT(DISTINCT s.fare_conditions) > 1
ORDER BY classes_count, segments_count;
