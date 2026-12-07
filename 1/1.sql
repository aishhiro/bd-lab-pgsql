SELECT model, range, speed
FROM airplanes_data
WHERE range BETWEEN 3000 AND 7000
ORDER BY range DESC;
