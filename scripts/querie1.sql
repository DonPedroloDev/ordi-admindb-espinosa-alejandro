use espinosa_rodriguez_alejandro;

SELECT 
    p.id,
    p.nombre,
    p.apellido,
    SUM(TIMESTAMPDIFF(HOUR, he.fecha_ingreso, he.fecha_egreso)) AS horas_estancia
FROM historial_estancias he
JOIN pacientes p ON p.id = he.paciente_id
WHERE he.fecha_ingreso >= DATE_FORMAT(CURDATE(), '%Y-01-01')
GROUP BY p.id, p.nombre, p.apellido
ORDER BY horas_estancia DESC
LIMIT 5;
