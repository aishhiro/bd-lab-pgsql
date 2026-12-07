SELECT t.passenger_name, t.ticket_no, s.flight_id, f.actual_departure
FROM segments s
JOIN tickets t ON t.ticket_no = s.ticket_no
JOIN flights f ON f.flight_id = s.flight_id
LEFT JOIN boarding_passes bp
       ON bp.ticket_no = s.ticket_no AND bp.flight_id = s.flight_id
WHERE f.actual_departure IS NOT NULL
  AND bp.ticket_no IS NULL;
