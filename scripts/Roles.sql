USE espinosa_rodriguez_alejandro;

-- ============================================
-- 1. CREAR USUARIOS
-- ============================================

CREATE USER 'doctor'@'%' IDENTIFIED BY 'Doctor';
CREATE USER 'enfermero'@'%' IDENTIFIED BY 'Enfermero';
CREATE USER 'almacen_aux'@'%' IDENTIFIED BY 'Almacen';

-- ============================================
-- 2. ASIGNAR PERMISOS
-- ============================================

-- DOCTOR → Leer y escribir (SELECT, INSERT, UPDATE)
GRANT SELECT, INSERT, UPDATE ON espinosa_rodriguez_alejandro.* TO 'doctor'@'%';

-- ENFERMERO → Solo lectura (SELECT)
GRANT SELECT ON espinosa_rodriguez_alejandro.* TO 'enfermero'@'%';

-- AUXILIAR DE ALMACÉN → Leer, Escribir, Eliminar (SELECT, INSERT, UPDATE, DELETE)
GRANT SELECT, INSERT, UPDATE, DELETE ON espinosa_rodriguez_alejandro.* TO 'almacen_aux'@'%';

-- ============================================
-- 3. APLICAR CAMBIOS
-- ============================================
FLUSH PRIVILEGES;
