SELECT model, range, speed
FROM airplanes_data
WHERE model ->> 'en' LIKE 'Airbus%' OR model ->> 'en' LIKE 'Boeing%';
