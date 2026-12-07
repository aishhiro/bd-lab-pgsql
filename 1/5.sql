SELECT r.route_no, r.departure_airport, r.arrival_airport,
       r.aircraft_code, a.model
FROM routes r
JOIN airplanes_data a ON a.airplane_code = r.aircraft_code;
