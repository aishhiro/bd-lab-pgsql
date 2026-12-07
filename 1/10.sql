SELECT t.passenger_id,
       t.passenger_name,
       COUNT(*) AS segments_count,
       COUNT(DISTINCT s.fare_conditions) AS classes_count
FROM segments s
JOIN tickets t ON t.ticket_no = s.ticket_no
GROUP BY t.passenger_id, t.passenger_name
HAVING COUNT(DISTINCT s.fare_conditions) > 1
ORDER BY classes_count DESC, segments_count DESC;
