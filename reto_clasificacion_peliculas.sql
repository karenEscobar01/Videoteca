-- creaccion de base de datos para  la videoteca 
CREATE DATABASE IF NOT EXISTS Videoteca;

USE Videoteca;

CREATE TABLE IF NOT EXISTS peliculas(
id INT AUTO_INCREMENT PRIMARY KEY,
titulo VARCHAR(100),
edad_permitida INT
);

-- insertar datos ala tabla para Realizar las respectivas pruebas 
INSERT INTO peliculas(titulo, edad_permitida) VALUES 
("El castillo vagabundo", 10),
("Buscando a nemo", 8),
("Frozen", 9),
("A todos los chicos de los que me enamoré", 15),
("Culpa mia", 17),
("A dos metros de ti", 16),
("50 Sombras de Grey", 22),
("Diario de una ninfomana", 28),
("Camino hacia el terror", 30);

-- contruir una funcion para clasificar las peliculas 

DELIMITER //

CREATE FUNCTION clasificar_pelicula(p_edad INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
  -- variable temporal que almacena la categoria de las peliculas
  DECLARE v_clasificacion VARCHAR(20);
   -- intruccion que evalua la edad y define la categoria pelicula
   IF p_edad < 13 THEN
        SET v_clasificacion = 'Para niños';
    ELSEIF p_edad >= 13 AND p_edad < 18 THEN
        SET v_clasificacion = 'Para adolescentes';
    ELSE
        SET v_clasificacion = 'Para adultos';
    END IF;
     
     -- Retorna el resultado de la funcion
     RETURN v_clasificacion;
END//

DELIMITER ;

-- select se usa para consultar    la pelicula y su clasificacion ordenandolas asendentemente de forma alfabetica

SELECT
    titulo,
    clasificar_pelicula(edad_permitida) AS clasificacion
FROM
    peliculas
ORDER BY
    titulo ASC;