-- Ejemplo didáctico para SQLite. Todos los datos son ficticios.
-- Ejecutar con sqlite3 < ejemplos/vigencia-cuotas.sql
-- Ambos proveedores cotizan el mismo resultado del mismo partido.
-- A efectos del ejemplo, se consulta a las 12:00:00 UTC del 1 de junio.
-- A partir de 300 segundos de antigüedad, esta demostración marca la cuota para revisión.
-- En BowBets, la decisión también depende de cuánto falta para el partido.

WITH cuotas (fuente, cuota, capturada, guardada) AS (
  VALUES
    ('Proveedor A', 2.10, '2026-06-01 11:50:00', '2026-06-01 11:59:50'),
    ('Proveedor B', 2.08, '2026-06-01 11:59:50', '2026-06-01 11:59:55')
),
antiguedad AS (
  SELECT fuente, cuota,
         unixepoch('2026-06-01 12:00:00') - unixepoch(capturada) AS segundos_desde_captura,
         unixepoch('2026-06-01 12:00:00') - unixepoch(guardada) AS segundos_desde_guardado
  FROM cuotas
)
SELECT fuente, cuota, segundos_desde_captura, segundos_desde_guardado,
       CASE WHEN segundos_desde_captura >= 300 THEN 'revisar' ELSE 'vigente' END AS estado
FROM antiguedad
ORDER BY fuente;
