SELECT status, COUNT(*) AS flights_count
FROM flights
GROUP BY status
ORDER BY flights_count DESC;
