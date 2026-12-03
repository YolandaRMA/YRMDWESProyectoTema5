CREATE TABLE IF NOT EXISTS T01_Usuario (
    T01_CodUsuario VARCHAR(8) NOT NULL PRIMARY KEY,
    T01_Password VARCHAR(255) NOT NULL,
    T01_DescUsuario VARCHAR(255) NOT NULL,
    -- Número de conexiones: solo admite valores positivos o cero.
    -- Si no se indica un valor, se establece inicialmente en 1.
    T01_NumConexiones INT UNSIGNED NOT NULL DEFAULT 1,
    T01_FechaHoraUltimaConexion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    T01_Perfil ENUM('usuario', 'administrador') NOT NULL DEFAULT 'usuario',
    -- LONGBLOB permite almacenar imágenes u otros datos binarios de gran tamaño.
    T01_ImagenUsuario LONGBLOB NULL,
-- Se comprueba que el código del usuario tenga entre 4 y 8 caracteres.
    CHECK (CHAR_LENGTH(T01_CodUsuario) BETWEEN 4 AND 8)
);

CREATE TABLE IF NOT EXISTS T02_Departamento (
    T02_CodDepartamento CHAR(3) NOT NULL PRIMARY KEY,
    T02_DescDepartamento VARCHAR(255) NOT NULL,
    T02_FechaCreacionDepartamento DATETIME NOT NULL,
    T02_VolumenDeNegocio FLOAT NOT NULL,
    T02_FechaBajaDepartamento DATETIME NULL
);

-- Se insertan los usuarios iniciales de la aplicación.
-- La contraseña se genera con SHA2, concatenando el código del usuario
-- y la palabra 'paso', utilizando el algoritmo SHA-256.

INSERT INTO T01_Usuario (T01_CodUsuario,T01_Password,T01_DescUsuario,T01_NumConexiones,T01_Perfil,T01_ImagenUsuario) VALUES
('admin', SHA2(CONCAT('admin', 'paso'), 256), 'Administrador', 0, 'administrador', NULL),
('amor', SHA2(CONCAT('amor', 'paso'), 256), 'Amor Rodríguez', 0, 'usuario', NULL),
('heraclio', SHA2(CONCAT('heraclio', 'paso'), 256), 'Heraclio Borbujo', 0, 'usuario', NULL),
('yolanda', SHA2(CONCAT('yolanda', 'paso'), 256), 'Yolanda Rodríguez', 0, 'usuario', NULL),
('juanmi', SHA2(CONCAT('juanmi', 'paso'), 256), 'Juan Miguel Domínguez', 0, 'usuario', NULL),
('moises', SHA2(CONCAT('moises', 'paso'), 256), 'Moises Domínguez', 0, 'usuario', NULL),
('juan', SHA2(CONCAT('juan', 'paso'), 256), 'Juan Rivera', 0, 'usuario', NULL),
('alvaro', SHA2(CONCAT('alvaro', 'paso'), 256), 'Alvaro Calderón', 0, 'usuario', NULL),
('santiago', SHA2(CONCAT('santiago', 'paso'), 256), 'Santiago González', 0, 'usuario', NULL);


-- Se insertan seis departamentos de ejemplo.

INSERT INTO T02_Departamento VALUES
    ('DEV', 'Desarrollo de Software', '2020-01-15 09:00:00', 350000.50, NULL),
    ('WEB', 'Desarrollo Web', '2020-03-10 10:30:00', 275000.75, NULL),
    ('BBD', 'Bases de Datos', '2020-06-20 08:00:00', 180000.00, NULL),
    ('CIB', 'Ciberseguridad', '2021-02-01 09:15:00', 220000.25, NULL),
    ('TES', 'Pruebas y Calidad del Software', '2021-05-12 11:00:00', 95000.50, NULL),
    ('DIS', 'Diseño UX/UI', '2021-09-05 08:30:00', 85000.00, NULL);