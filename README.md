# 🎬 Videoteca - Clasificación de Películas

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Estado](https://img.shields.io/badge/Estado-Completado-success?style=for-the-badge)

Proyecto académico desarrollado en **MySQL** para crear una videoteca y clasificar automáticamente las películas según la edad permitida.

---

## 📚 Contenido

- [Descripción](#-descripción)
- [Objetivo](#-objetivo)
- [Base de datos](#-base-de-datos)
- [Reglas de clasificación](#-reglas-de-clasificación)
- [Datos de prueba](#-datos-de-prueba)
- [Cómo ejecutar el proyecto](#-cómo-ejecutar-el-proyecto)
- [Consulta principal](#-consulta-principal)
- [Resultados esperados](#-resultados-esperados)
- [Evidencias](#-evidencias)
- [Tecnologías utilizadas](#-tecnologías-utilizadas)

---

## 🧾 Descripción

Este proyecto administra una colección básica de películas mediante una base de datos llamada `Videoteca`. Cada película posee un título y una edad mínima o permitida.

Mediante una función almacenada, el sistema asigna una categoría a cada película:

- 👶 Para niños
- 🧑 Para adolescentes
- 🔞 Para adultos

Finalmente, se realiza una consulta que presenta todas las películas clasificadas y ordenadas alfabéticamente.

---

## 🎯 Objetivo

Demostrar el uso de los siguientes conceptos de MySQL:

- Creación de bases de datos.
- Creación y uso de tablas.
- Inserción de registros.
- Declaración de variables.
- Uso de estructuras condicionales `IF`.
- Creación de funciones almacenadas.
- Consultas con alias.
- Ordenamiento de resultados con `ORDER BY`.

---

## 🗄️ Base de datos

### Creación

El script crea la base de datos `Videoteca` si todavía no existe y la selecciona como base de trabajo:

```sql
CREATE DATABASE IF NOT EXISTS Videoteca;
USE Videoteca;
```

### Tabla `peliculas`

La tabla almacena la información principal de cada película.

| Campo | Tipo | Descripción |
|---|---|---|
| `id` | `INT` | Identificador único generado automáticamente |
| `titulo` | `VARCHAR(100)` | Nombre de la película |
| `edad_permitida` | `INT` | Edad mínima o permitida |

La columna `id` es la clave primaria y utiliza `AUTO_INCREMENT`.

```sql
CREATE TABLE IF NOT EXISTS peliculas(
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100),
    edad_permitida INT
);
```

---

## 🧠 Reglas de clasificación

La función `clasificar_pelicula()` recibe como parámetro la edad permitida de una película y retorna su clasificación:

| Edad recibida | Resultado |
|---|---|
| Menor de `13` | `Para niños` |
| Desde `13` hasta menor de `18` | `Para adolescentes` |
| Desde `18` en adelante | `Para adultos` |

### Flujo de decisión

```text
edad < 13
    └── Para niños

edad >= 13 y edad < 18
    └── Para adolescentes

edad >= 18
    └── Para adultos
```

### Función almacenada

```sql
CREATE FUNCTION clasificar_pelicula(p_edad INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    DECLARE v_clasificacion VARCHAR(20);

    IF p_edad < 13 THEN
        SET v_clasificacion = 'Para niños';
    ELSEIF p_edad >= 13 AND p_edad < 18 THEN
        SET v_clasificacion = 'Para adolescentes';
    ELSE
        SET v_clasificacion = 'Para adultos';
    END IF;

    RETURN v_clasificacion;
END
```

---

## 🎞️ Datos de prueba

El proyecto contiene nueve registros:

| Película | Edad permitida | Clasificación |
|---|---:|---|
| El castillo vagabundo | 10 | Para niños |
| Buscando a Nemo | 8 | Para niños |
| Frozen | 9 | Para niños |
| A todos los chicos de los que me enamoré | 15 | Para adolescentes |
| Culpa mía | 17 | Para adolescentes |
| A dos metros de ti | 16 | Para adolescentes |
| 50 Sombras de Grey | 22 | Para adultos |
| Diario de una ninfómana | 28 | Para adultos |
| Camino hacia el terror | 30 | Para adultos |

---

## ▶️ Cómo ejecutar el proyecto

1. Instala **MySQL Server** y un cliente como **MySQL Workbench**.
2. Abre [reto_clasificacion_peliculas.sql](reto_clasificacion_peliculas.sql).
3. Ejecuta todo el contenido del script.
4. Confirma que se haya creado la base de datos `Videoteca`.
5. Verifica la tabla `peliculas`.
6. Comprueba la función `clasificar_pelicula`.

> 💡 El script utiliza `DELIMITER //` para permitir la creación de la función almacenada sin que MySQL confunda los puntos y comas internos con el final del comando.

---

## 🔎 Consulta principal

La consulta obtiene el título de cada película y aplica la función para calcular su clasificación:

```sql
SELECT
    titulo,
    clasificar_pelicula(edad_permitida) AS clasificacion
FROM
    peliculas
ORDER BY
    titulo ASC;
```

### Explicación

- `titulo`: muestra el nombre de la película.
- `clasificar_pelicula(edad_permitida)`: envía la edad almacenada a la función.
- `AS clasificacion`: asigna el nombre `clasificacion` a la columna resultante.
- `FROM peliculas`: indica que los datos provienen de la tabla `peliculas`.
- `ORDER BY titulo ASC`: ordena los registros alfabéticamente de forma ascendente.

---

## ✅ Resultados esperados

La consulta devuelve las películas ordenadas alfabéticamente:

```text
50 Sombras de Grey                    Para adultos
A dos metros de ti                    Para adolescentes
A todos los chicos de los que me enamoré  Para adolescentes
Buscando a Nemo                       Para niños
Camino hacia el terror                Para adultos
Culpa mía                             Para adolescentes
Diario de una ninfómana               Para adultos
El castillo vagabundo                 Para niños
Frozen                                Para niños
```

---

## 🖼️ Evidencias

### Ejecución del script

![Ejecución del script SQL](evidencia.png)

Esta imagen muestra la creación de la base de datos, la tabla, los datos y la función almacenada.

### Consulta y clasificación

![Resultados de la clasificación](resultados.png)

Esta imagen muestra el resultado final de la consulta ordenado por el título de cada película.

---

## 🛠️ Tecnologías utilizadas

- **MySQL** - Motor de base de datos
- **SQL** - Lenguaje utilizado para definir y consultar los datos
- **MySQL Workbench** - Entorno gráfico usado para ejecutar y visualizar el script
