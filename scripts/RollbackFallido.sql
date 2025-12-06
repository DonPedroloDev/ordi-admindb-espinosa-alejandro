-- SCRIPT QUE PROVOCA ROLLBACK
USE espinosa_rodriguez_alejandro;

START TRANSACTION;

-- Crear 10 médicos válidos (IDs 1–10 garantizados)
INSERT INTO medicos (nombre, apellido, especialidad, numero_colegiado, sede_id, created_at, created_by, updated_at, updated_by, active)
VALUES
('Medico1', 'Apellido1', 'Cardiología', 'C001', 1, NOW(), 'sys', NOW(), 'sys', 1),
('Medico2', 'Apellido2', 'Pediatría',   'C002', 1, NOW(), 'sys', NOW(), 'sys', 1),
('Medico3', 'Apellido3', 'Dermatología','C003', 1, NOW(), 'sys', NOW(), 'sys', 1),
('Medico4', 'Apellido4', 'Neurología',  'C004', 1, NOW(), 'sys', NOW(), 'sys', 1),
('Medico5', 'Apellido5', 'Urgencias',   'C005', 1, NOW(), 'sys', NOW(), 'sys', 1),
('Medico6', 'Apellido6', 'Trauma',      'C006', 1, NOW(), 'sys', NOW(), 'sys', 1),
('Medico7', 'Apellido7', 'General',     'C007', 1, NOW(), 'sys', NOW(), 'sys', 1),
('Medico8', 'Apellido8', 'Oftalmo',     'C008', 1, NOW(), 'sys', NOW(), 'sys', 1),
('Medico9', 'Apellido9', 'Gastro',      'C009', 1, NOW(), 'sys', NOW(), 'sys', 1),
('Medico10','Apellido10','Endocrino',   'C010', 1, NOW(), 'sys', NOW(), 'sys', 1);

-- Crear 10 pacientes válidos (IDs 1–10 garantizados)
INSERT INTO pacientes (nombre, apellido, fecha_nacimiento, telefono, email, aseguradora_id, created_at, created_by, updated_at, updated_by, active)
VALUES
('Paciente1', 'Apellido1', '1990-01-01', '111111', 'p1@mail.com', 1, NOW(),'sys',NOW(),'sys',1),
('Paciente2', 'Apellido2', '1990-02-01', '222222', 'p2@mail.com', 1, NOW(),'sys',NOW(),'sys',1),
('Paciente3', 'Apellido3', '1990-03-01', '333333', 'p3@mail.com', 1, NOW(),'sys',NOW(),'sys',1),
('Paciente4', 'Apellido4', '1990-04-01', '444444', 'p4@mail.com', 1, NOW(),'sys',NOW(),'sys',1),
('Paciente5', 'Apellido5', '1990-05-01', '555555', 'p5@mail.com', 1, NOW(),'sys',NOW(),'sys',1),
('Paciente6', 'Apellido6', '1990-06-01', '666666', 'p6@mail.com', 1, NOW(),'sys',NOW(),'sys',1),
('Paciente7', 'Apellido7', '1990-07-01', '777777', 'p7@mail.com', 1, NOW(),'sys',NOW(),'sys',1),
('Paciente8', 'Apellido8', '1990-08-01', '888888', 'p8@mail.com', 1, NOW(),'sys',NOW(),'sys',1),
('Paciente9', 'Apellido9', '1990-09-01', '999999', 'p9@mail.com', 1, NOW(),'sys',NOW(),'sys',1),
('Paciente10','Apellido10','1990-10-01', '101010', 'p10@mail.com',1, NOW(),'sys',NOW(),'sys',1);

-- Crear 10 citas, cada paciente con un médico diferente 1–10
INSERT INTO citas (paciente_id, medico_id, fecha, consultorio, motivo, sede_id, created_at, created_by, updated_at, updated_by, active)
VALUES
(1, 1, NOW(), '101', 'Consulta general', 'asd', NOW(),'sys',NOW(),'sys',1),
(2, 2, NOW(), '102', 'Dolor', 1, NOW(),'sys',NOW(),'sys',1),
(3, 3, NOW(), '103', 'Revisión', 1, NOW(),'sys',NOW(),'sys',1),
(4, 4, NOW(), '104', 'Chequeo', 1, NOW(),'sys',NOW(),'sys',1),
(5, 5, NOW(), '105', 'Fiebre', 1, NOW(),'sys',NOW(),'sys',1),
(6, 6, NOW(), '106', 'Golpe', 1, NOW(),'sys',NOW(),'sys',1),
(7, 7, NOW(), '107', 'Vista', 1, NOW(),'sys',NOW(),'sys',1),
(8, 8, NOW(), '108', 'Gastritis', 1, NOW(),'sys',NOW(),'sys',1),
(9, 9, NOW(), '109', 'Control', 1, NOW(),'sys',NOW(),'sys',1),
(10,10, NOW(),'110','Endocrino',1, NOW(),'sys',NOW(),'sys',1);

COMMIT;
