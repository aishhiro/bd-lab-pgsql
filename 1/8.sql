-- 8. Оплаченный класс не совпадает с классом назначенного места
SELECT
    t.passenger_name,
    f.flight_id,
    a.model ->> 'en' AS airplane_model,
    bp.seat_no,
    s.fare_conditions AS paid_fare_conditions,
    seat.fare_conditions AS actual_fare_conditions
FROM bookings.segments AS s
JOIN bookings.tickets AS t
  ON t.ticket_no = s.ticket_no
JOIN bookings.flights AS f
  ON f.flight_id = s.flight_id
JOIN bookings.routes AS r
  ON r.route_no = f.route_no
JOIN bookings.airplanes_data AS a
  ON a.airplane_code = r.airplane_code
JOIN bookings.boarding_passes AS bp
  ON bp.ticket_no = s.ticket_no
 AND bp.flight_id = s.flight_id
JOIN bookings.seats AS seat
  ON seat.airplane_code = r.airplane_code
 AND seat.seat_no = bp.seat_no
WHERE s.fare_conditions <> seat.fare_conditions;
