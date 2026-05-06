CREATE DATABASE Clinica;
GO

USE Clinica;
GO

CREATE TABLE Pacientes (
    id_paciente INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    telefono VARCHAR(20)
);

CREATE TABLE Doctores (
    id_doctor INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(100),
    especialidad VARCHAR(100)
);

CREATE TABLE Citas (
    id_cita INT PRIMARY KEY IDENTITY(1,1),
    fecha DATETIME,
    id_paciente INT,
    id_doctor INT,
    FOREIGN KEY (id_paciente) REFERENCES Pacientes(id_paciente),
    FOREIGN KEY (id_doctor) REFERENCES Doctores(id_doctor)
);
