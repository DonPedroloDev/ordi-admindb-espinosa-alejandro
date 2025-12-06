DROP DATABASE IF EXISTS espinosa_rodriguez_alejandro;
CREATE DATABASE espinosa_rodriguez_alejandro;
USE espinosa_rodriguez_alejandro;

-- Tabla: sedes
CREATE TABLE sedes (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100),
  direccion VARCHAR(255),

  created_at DATETIME,
  created_by VARCHAR(50),
  updated_at DATETIME,
  updated_by VARCHAR(50),
  active BOOLEAN
);

-- Tabla: aseguradoras
CREATE TABLE aseguradoras (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(150),
  telefono VARCHAR(50),
  email VARCHAR(100),

  created_at DATETIME,
  created_by VARCHAR(50),
  updated_at DATETIME,
  updated_by VARCHAR(50),
  active BOOLEAN
);

-- Tabla: pacientes
CREATE TABLE pacientes (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(150),
  apellido VARCHAR(150),
  fecha_nacimiento DATE,
  telefono VARCHAR(50),
  email VARCHAR(100),
  aseguradora_id INT,

  created_at DATETIME,
  created_by VARCHAR(50),
  updated_at DATETIME,
  updated_by VARCHAR(50),
  active BOOLEAN,

  FOREIGN KEY (aseguradora_id) REFERENCES aseguradoras(id)
);

-- Tabla: medicos
CREATE TABLE medicos (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(150),
  apellido VARCHAR(150),
  especialidad VARCHAR(100),
  numero_colegiado VARCHAR(50),

  sede_id INT,

  created_at DATETIME,
  created_by VARCHAR(50),
  updated_at DATETIME,
  updated_by VARCHAR(50),
  active BOOLEAN,

  FOREIGN KEY (sede_id) REFERENCES sedes(id)
);

-- Tabla: citas
CREATE TABLE citas (
  id INT PRIMARY KEY AUTO_INCREMENT,
  paciente_id INT,
  medico_id INT,
  fecha DATETIME,
  consultorio VARCHAR(50),
  motivo VARCHAR(255),

  sede_id INT,

  created_at DATETIME,
  created_by VARCHAR(50),
  updated_at DATETIME,
  updated_by VARCHAR(50),
  active BOOLEAN,

  FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
  FOREIGN KEY (medico_id) REFERENCES medicos(id),
  FOREIGN KEY (sede_id) REFERENCES sedes(id)
);

-- Tabla: consultas
CREATE TABLE consultas (
  id INT PRIMARY KEY AUTO_INCREMENT,
  paciente_id INT,
  medico_id INT,
  cita_id INT,
  fecha DATETIME,
  diagnostico VARCHAR(255),
  tratamiento VARCHAR(255),
  signos_vitales INT,

  created_at DATETIME,
  created_by VARCHAR(50),
  updated_at DATETIME,
  updated_by VARCHAR(50),
  active BOOLEAN,

  FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
  FOREIGN KEY (medico_id) REFERENCES medicos(id),
  FOREIGN KEY (cita_id) REFERENCES citas(id)
);

-- Tabla: medicamentos
CREATE TABLE medicamentos (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(150),
  descripcion VARCHAR(255),

  created_at DATETIME,
  created_by VARCHAR(50),
  updated_at DATETIME,
  updated_by VARCHAR(50),
  active BOOLEAN
);

-- Tabla: medicamentos_consulta
CREATE TABLE medicamentos_consulta (
  id INT PRIMARY KEY AUTO_INCREMENT,
  consulta_id INT,
  medicamento_id INT,
  fecha DATETIME,

  created_at DATETIME,
  created_by VARCHAR(50),
  updated_at DATETIME,
  updated_by VARCHAR(50),
  active BOOLEAN,

  FOREIGN KEY (consulta_id) REFERENCES consultas(id),
  FOREIGN KEY (medicamento_id) REFERENCES medicamentos(id)
);

-- Tabla: historial_estancias
CREATE TABLE historial_estancias (
  id INT PRIMARY KEY AUTO_INCREMENT,
  paciente_id INT,
  fecha_ingreso DATETIME,
  fecha_egreso DATETIME,
  sede_id INT,

  created_at DATETIME,
  created_by VARCHAR(50),
  updated_at DATETIME,
  updated_by VARCHAR(50),
  active BOOLEAN,

  FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
  FOREIGN KEY (sede_id) REFERENCES sedes(id)
);
