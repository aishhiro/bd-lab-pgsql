SELECT model, range,
       CASE
           WHEN range < 3000 THEN 'Ближнемагистральный'
           WHEN range BETWEEN 3000 AND 6000 THEN 'Среднемагистральный'
           ELSE 'Дальнемагистральный'
       END AS type
FROM airplanes_data;
