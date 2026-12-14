USE logica_literaria;
ALTER TABLE registros ADD COLUMN IF NOT EXISTS codigo_corto VARCHAR(20) NULL FIRST;
CREATE TABLE IF NOT EXISTS estudiantes_codigos (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 identificador VARCHAR(40) NOT NULL UNIQUE
) ENGINE=InnoDB;
INSERT IGNORE INTO estudiantes_codigos (identificador)
SELECT DISTINCT codigo FROM registros ORDER BY codigo;
UPDATE registros r JOIN estudiantes_codigos e ON e.identificador=r.codigo
SET r.codigo_corto=CONCAT('EST', LPAD(e.id,GREATEST(3,CHAR_LENGTH(e.id)),'0'));
