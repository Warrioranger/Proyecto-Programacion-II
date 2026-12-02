CREATE DATABASE IF NOT EXISTS arenacup;
USE arenacup;

CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    rol VARCHAR(20) NOT NULL DEFAULT 'USUARIO'
);

CREATE TABLE IF NOT EXISTS equipos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    escudo VARCHAR(500) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    usuario_id INT NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'PENDIENTE',
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

CREATE TABLE IF NOT EXISTS torneos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    imagen VARCHAR(500) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    premio DECIMAL(12,2) NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',
    campeon_id INT DEFAULT NULL,
    FOREIGN KEY (campeon_id) REFERENCES equipos(id)
);

CREATE TABLE IF NOT EXISTS torneo_equipos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    torneo_id INT NOT NULL,
    equipo_id INT NOT NULL,
    UNIQUE (torneo_id, equipo_id),
    FOREIGN KEY (torneo_id) REFERENCES torneos(id),
    FOREIGN KEY (equipo_id) REFERENCES equipos(id)
);

CREATE TABLE IF NOT EXISTS rondas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    torneo_id INT NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    numero INT NOT NULL,
    UNIQUE (torneo_id, numero),
    FOREIGN KEY (torneo_id) REFERENCES torneos(id)
);

CREATE TABLE IF NOT EXISTS partidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ronda_id INT NOT NULL,
    numero INT NOT NULL,
    equipo1_id INT DEFAULT NULL,
    equipo2_id INT DEFAULT NULL,
    marcador1 INT DEFAULT NULL,
    marcador2 INT DEFAULT NULL,
    ganador_id INT DEFAULT NULL,
    siguiente_partido_id INT DEFAULT NULL,
    posicion_siguiente INT DEFAULT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'PENDIENTE',
    UNIQUE (ronda_id, numero),
    FOREIGN KEY (ronda_id) REFERENCES rondas(id),
    FOREIGN KEY (equipo1_id) REFERENCES equipos(id),
    FOREIGN KEY (equipo2_id) REFERENCES equipos(id),
    FOREIGN KEY (ganador_id) REFERENCES equipos(id),
    FOREIGN KEY (siguiente_partido_id) REFERENCES partidos(id)
);