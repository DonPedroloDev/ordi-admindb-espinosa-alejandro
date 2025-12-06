use espinosa_rodriguez_alejandro;

WITH medicamento_top AS (
    SELECT 
        m.id AS medicamento_id,
        m.nombre AS medicamento,
        COUNT(DISTINCT mc.consulta_id) AS total_clientes
    FROM medicamentos_consulta mc
    JOIN medicamentos m ON mc.medicamento_id = m.id
    WHERE MONTH(mc.fecha) = 6
    GROUP BY m.id, m.nombre
    ORDER BY total_clientes DESC
    LIMIT 1
)
SELECT
    mt.medicamento,
    mt.total_clientes,
    DAY(mc.fecha) AS dia_mas_utilizado,
    COUNT(*) AS veces_en_el_dia
FROM medicamento_top mt
JOIN medicamentos_consulta mc 
    ON mc.medicamento_id = mt.medicamento_id
WHERE MONTH(mc.fecha) = 6
GROUP BY DAY(mc.fecha), mt.medicamento, mt.total_clientes
ORDER BY veces_en_el_dia DESC
LIMIT 1;

