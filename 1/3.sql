SELECT
    model ->> 'en' AS airplane_model,
    range,
    CASE
        WHEN range < 3000 THEN 'Ближнемагистральный'
        WHEN range <= 6000 THEN 'Среднемагистральный'
        ELSE 'Дальнемагистральный'
    END AS type
FROM bookings.airplanes_data;
