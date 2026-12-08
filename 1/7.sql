SELECT
    t.passenger_name,
    t.ticket_no,
    s.flight_id,
    f.actual_departure
FROM bookings.segments AS s
JOIN bookings.tickets AS t
  ON t.ticket_no = s.ticket_no
JOIN bookings.flights AS f
  ON f.flight_id = s.flight_id
LEFT JOIN bookings.boarding_passes AS bp
  ON bp.ticket_no = s.ticket_no
 AND bp.flight_id = s.flight_id
WHERE f.actual_departure IS NOT NULL
  AND f.actual_departure <= CURRENT_TIMESTAMP
  AND bp.ticket_no IS NULL;
