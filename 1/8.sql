SELECT t.passenger_name,
       s.flight_id,
       a.model AS airplane_model,
       bp.seat_no,
       s.fare_conditions AS paid_class,
       st.fare_conditions AS actual_class
FROM segments s
JOIN tickets t ON t.ticket_no = s.ticket_no
JOIN boarding_passes bp
     ON bp.ticket_no = s.ticket_no AND bp.flight_id = s.flight_id
JOIN flights f ON f.flight_id = s.flight_id
JOIN airplanes_data a ON a.airplane_code = f.aircraft_code
JOIN seats st
     ON st.aircraft_code = f.aircraft_code AND st.seat_no = bp.seat_no
WHERE s.fare_conditions <> st.fare_conditions;
