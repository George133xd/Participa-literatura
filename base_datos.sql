CREATE DATABASE IF NOT EXISTS logica_literaria CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE logica_literaria;
CREATE TABLE IF NOT EXISTS registros (codigo VARCHAR(40) NOT NULL,tipo VARCHAR(20) NOT NULL,item INTEGER NOT NULL,contenido TEXT NOT NULL,fecha VARCHAR(30) NOT NULL,nota INTEGER NULL,PRIMARY KEY(codigo,tipo,item));
