USE espinosa_rodriguez_alejandro;

-- SEDES
INSERT INTO sedes (nombre, direccion, created_at, created_by, updated_at, updated_by, active)
VALUES
('Sede Centro', 'Calle 10 #123', NOW(), 'admin', NOW(), 'admin', 1),
('Sede Norte', 'Avenida Yucatán #55', NOW(), 'admin', NOW(), 'admin', 1),
('Sede Sur', 'Col. México #221', NOW(), 'admin', NOW(), 'admin', 1),
('Sede Oriente', 'Calle 30 #99', NOW(), 'admin', NOW(), 'admin', 1),
('Sede Poniente', 'Calle 80 #10', NOW(), 'admin', NOW(), 'admin', 1);

-- ASEGURADORAS
INSERT INTO aseguradoras (nombre, telefono, email, created_at, created_by, updated_at, updated_by, active)
VALUES
('Axa', '9992000001', 'contacto@axa.com', NOW(), 'admin', NOW(), 'admin', 1),
('GNP', '9992000002', 'info@gnp.com', NOW(), 'admin', NOW(), 'admin', 1),
('MetLife', '9992000003', 'servicio@metlife.com', NOW(), 'admin', NOW(), 'admin', 1),
('Seguros Yucatán', '9992000004', 'contacto@sy.com', NOW(), 'admin', NOW(), 'admin', 1),
('Mapfre', '9992000005', 'info@mapfre.com', NOW(), 'admin', NOW(), 'admin', 1);

-- PACIENTES
INSERT INTO pacientes (nombre, apellido, fecha_nacimiento, telefono, email, aseguradora_id, created_at, created_by, updated_at, updated_by, active)
VALUES
('Juan', 'Pérez', '1990-01-01', '9991000001', 'juan@example.com', 1, NOW(), 'admin', NOW(), 'admin', 1),
('María', 'Gómez', '1985-05-12', '9991000002', 'maria@example.com', 2, NOW(), 'admin', NOW(), 'admin', 1),
('Luis', 'Hernández', '1978-09-20', '9991000003', 'luis@example.com', 3, NOW(), 'admin', NOW(), 'admin', 1),
('Ana', 'Cruz', '1995-03-15', '9991000004', 'ana@example.com', 4, NOW(), 'admin', NOW(), 'admin', 1),
('Carlos', 'Mena', '1992-11-30', '9991000005', 'carlos@example.com', 5, NOW(), 'admin', NOW(), 'admin', 1);

-- MEDICOS
INSERT INTO medicos (nombre, apellido, especialidad, numero_colegiado, sede_id, created_at, created_by, updated_at, updated_by, active)
VALUES
('Dr. José', 'Martínez', 'Cardiología', 'MC-001', 1, NOW(), 'admin', NOW(), 'admin', 1),
('Dr. Luis', 'Vargas', 'Dermatología', 'MC-002', 2, NOW(), 'admin', NOW(), 'admin', 1),
('Dra. Sofía', 'Ramos', 'Pediatría', 'MC-003', 3, NOW(), 'admin', NOW(), 'admin', 1),
('Dra. Elena', 'Torres', 'Neurología', 'MC-004', 4, NOW(), 'admin', NOW(), 'admin', 1),
('Dr. Pablo', 'Santos', 'Ortopedia', 'MC-005', 5, NOW(), 'admin', NOW(), 'admin', 1);

-- CITAS
INSERT INTO citas (paciente_id, medico_id, fecha, consultorio, motivo, sede_id, created_at, created_by, updated_at, updated_by, active)
VALUES
(1, 1, NOW(), '101', 'Dolor de pecho', 1, NOW(), 'admin', NOW(), 'admin', 1),
(2, 2, NOW(), '102', 'Alergia', 2, NOW(), 'admin', NOW(), 'admin', 1),
(3, 3, NOW(), '103', 'Revisión general', 3, NOW(), 'admin', NOW(), 'admin', 1),
(4, 4, NOW(), '104', 'Dolor de cabeza', 4, NOW(), 'admin', NOW(), 'admin', 1),
(5, 5, NOW(), '105', 'Dolor de rodilla', 5, NOW(), 'admin', NOW(), 'admin', 1);

-- CONSULTAS
INSERT INTO consultas (paciente_id, medico_id, cita_id, fecha, diagnostico, tratamiento, signos_vitales, created_at, created_by, updated_at, updated_by, active)
VALUES
(1, 1, 1, NOW(), 'Taquicardia', 'Reposo', 80, NOW(), 'admin', NOW(), 'admin', 1),
(2, 2, 2, NOW(), 'Alergia leve', 'Antihistamínicos', 75, NOW(), 'admin', NOW(), 'admin', 1),
(3, 3, 3, NOW(), 'Sin novedad', 'Ninguno', 72, NOW(), 'admin', NOW(), 'admin', 1),
(4, 4, 4, NOW(), 'Migraña', 'Analgésicos', 78, NOW(), 'admin', NOW(), 'admin', 1),
(5, 5, 5, NOW(), 'Inflamación', 'Fisioterapia', 82, NOW(), 'admin', NOW(), 'admin', 1);

-- MEDICAMENTOS
INSERT INTO medicamentos (nombre, descripcion, created_at, created_by, updated_at, updated_by, active)
VALUES
('Paracetamol', 'Dolor y fiebre', NOW(), 'admin', NOW(), 'admin', 1),
('Ibuprofeno', 'Inflamación', NOW(), 'admin', NOW(), 'admin', 1),
('Loratadina', 'Alergias', NOW(), 'admin', NOW(), 'admin', 1),
('Omeprazol', 'Gastritis', NOW(), 'admin', NOW(), 'admin', 1),
('Amoxicilina', 'Infecciones', NOW(), 'admin', NOW(), 'admin', 1);

-- MEDICAMENTOS_CONSULTA
INSERT INTO medicamentos_consulta (consulta_id, medicamento_id, fecha, created_at, created_by, updated_at, updated_by, active)
VALUES
(1, 1, NOW(), NOW(), 'admin', NOW(), 'admin', 1),
(2, 3, NOW(), NOW(), 'admin', NOW(), 'admin', 1),
(3, 2, NOW(), NOW(), 'admin', NOW(), 'admin', 1),
(4, 5, NOW(), NOW(), 'admin', NOW(), 'admin', 1),
(5, 4, NOW(), NOW(), 'admin', NOW(), 'admin', 1);

-- HISTORIAL_ESTANCIAS
INSERT INTO historial_estancias (paciente_id, fecha_ingreso, fecha_egreso, sede_id, created_at, created_by, updated_at, updated_by, active)
VALUES
(1, NOW(), NOW(), 1, NOW(), 'admin', NOW(), 'admin', 1),
(2, NOW(), NOW(), 2, NOW(), 'admin', NOW(), 'admin', 1),
(3, NOW(), NOW(), 3, NOW(), 'admin', NOW(), 'admin', 1),
(4, NOW(), NOW(), 4, NOW(), 'admin', NOW(), 'admin', 1),
(5, NOW(), NOW(), 5, NOW(), 'admin', NOW(), 'admin', 1);

-- ============================================
-- NUEVAS CONSULTAS (ID 6–10)
-- ============================================

INSERT INTO consultas 
(paciente_id, medico_id, cita_id, fecha, diagnostico, tratamiento, signos_vitales, created_at, created_by, updated_at, updated_by, active)
VALUES
(1, 2, 1, '2025-06-05 10:30:00', 'Reacción alérgica', 'Loratadina 10mg', 78, NOW(), 'admin', NOW(), 'admin', 1),
(3, 1, 3, '2025-06-10 14:00:00', 'Dolor torácico leve', 'Reposo + Paracetamol', 80, NOW(), 'admin', NOW(), 'admin', 1),
(4, 5, 4, '2025-06-15 09:15:00', 'Gastritis', 'Omeprazol 20mg', 76, NOW(), 'admin', NOW(), 'admin', 1),
(2, 4, 2, '2025-06-20 16:40:00', 'Migraña recurrente', 'Ibuprofeno 400mg', 82, NOW(), 'admin', NOW(), 'admin', 1),
(5, 3, 5, '2025-06-25 11:50:00', 'Infección respiratoria leve', 'Amoxicilina 500mg', 85, NOW(), 'admin', NOW(), 'admin', 1);

-- ============================================
-- NUEVOS MEDICAMENTOS_CONSULTA (ID 6–10)
-- ============================================

INSERT INTO medicamentos_consulta 
(consulta_id, medicamento_id, fecha, created_at, created_by, updated_at, updated_by, active)
VALUES
(6, 3, '2025-06-05 10:35:00', NOW(), 'admin', NOW(), 'admin', 1), -- Loratadina
(7, 1, '2025-06-10 14:05:00', NOW(), 'admin', NOW(), 'admin', 1), -- Paracetamol
(8, 4, '2025-06-15 09:20:00', NOW(), 'admin', NOW(), 'admin', 1), -- Omeprazol
(9, 2, '2025-06-20 16:45:00', NOW(), 'admin', NOW(), 'admin', 1), -- Ibuprofeno
(10, 5, '2025-06-25 11:55:00', NOW(), 'admin', NOW(), 'admin', 1); -- Amoxicilina
