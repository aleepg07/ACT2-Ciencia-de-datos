/*
================================================================================
ESPECIALIZACIÓN EN INTELIGENCIA ARTIFICIAL - TALLER PRÁCTICO INTEGRADO
Analítica Académica con SQL, Extracción de Datos y Flujos Text-to-SQL
Guía de consultas sobre la base de datos universitaria (university.db)

Autores:
  - Paula Alexandra Ayala González
  - Luis Miguel Hernández Gonzáles
  - Jhon Fredy Panqueva Villamil

Motor: SQLite 3.x / DBCode / Antigravity
================================================================================
Estructura del Script:
  - PARTE I: BATERÍA PROGRESIVA DE CONSULTAS
      * BLOQUE A: Exploración, Ordenamiento y Filtros Básicos (1 - 8)
      * BLOQUE B: Manipulación de Datos — DML (1 - 8)
      * BLOQUE C: Cruces Relacionales y Carteleras (INNER JOIN) (1 - 9)
      * BLOQUE D: Auditoría de Registros Huérfanos (LEFT JOIN / Subconsultas) (1 - 4)
      * BLOQUE E: Agregaciones, Estadísticas y Cupos (GROUP BY / HAVING) (1 - 14)
  - PARTE II: RETOS INTEGRADORES E INTELIGENCIA ARTIFICIAL
      * Reto Integrador 1: Carga Académica por Carrera (Agregación Múltiple)
      * Reto Integrador 2: Auditoría Text-to-SQL con el Agente de Antigravity (IA / MCP)
================================================================================
*/

-- =============================================================================
-- BLOQUE A: EXPLORACIÓN, ORDENAMIENTO Y FILTROS BÁSICOS
-- =============================================================================

-- A.1. Mostrar todos los registros de la tabla USUARIOS.
-- Propósito: Inspección general de la entidad principal de personas en el sistema.
SELECT * 
FROM USUARIOS;

-- A.2. Mostrar únicamente el NOMBRE y APELLIDO de todos los usuarios.
-- Propósito: Proyección básica para listados de directorio y visualización pública.
SELECT NOMBRE, APELLIDO 
FROM USUARIOS;

-- A.3. Mostrar todas las carreras ordenadas alfabéticamente de forma ascendente.
-- Propósito: Catálogo estandarizado de programas académicos para oferta institucional.
SELECT * 
FROM CARRERAS 
ORDER BY NOMBRE ASC;

-- A.4. Mostrar los cursos ordenados alfabéticamente de forma descendente.
-- Propósito: Auditoría del catálogo general de asignaturas ordenadas de Z a A.
SELECT * 
FROM CURSOS 
ORDER BY NOMBRE DESC;

-- A.5. Mostrar los estudiantes que estén cursando el semestre 2.
-- Propósito: Filtro específico para monitorear cohortes de segundo semestre (ID_ROL = 1).
SELECT * 
FROM USUARIOS 
WHERE ID_ROL = 1 
  AND SEMESTRE = 2;

-- A.6. Mostrar los usuarios cuyo apellido sea 'Gomez'.
-- Propósito: Búsqueda patronímica. Valida la selectividad de filtros exactos sobre texto.
SELECT * 
FROM USUARIOS 
WHERE APELLIDO = 'Gomez';

-- A.7. Mostrar los estudiantes que pertenezcan al semestre 1 o al semestre 2.
-- Propósito: Identificación de estudiantes de primer año (población clave en retención).
SELECT * 
FROM USUARIOS 
WHERE ID_ROL = 1 
  AND SEMESTRE IN (1, 2);

-- A.8. Listar el ID_CURSO y el NOMBRE de todas las asignaturas de la Facultad de Ingeniería y Ciencias
-- (ID_FACULTAD = 1) cuyo nombre contenga palabras relacionadas con inteligencia o datos
-- (%Inteligentes%, %Aprendizaje% o %Datos%), ordenadas alfabéticamente.
-- Propósito: Filtrado temático para mallas curriculares de IA y Ciencia de Datos.
SELECT ID_CURSO, NOMBRE 
FROM CURSOS 
WHERE ID_FACULTAD = 1 
  AND (
      NOMBRE LIKE '%Inteligentes%' 
      OR NOMBRE LIKE '%Aprendizaje%' 
      OR NOMBRE LIKE '%Datos%'
  )
ORDER BY NOMBRE ASC;


-- =============================================================================
-- BLOQUE B: MANIPULACIÓN DE DATOS — DML (INSERT, UPDATE, DELETE)
-- =============================================================================

-- B.1. Insertar una nueva facultad en la tabla FACULTADES.
-- Propósito: Creación de nueva unidad académica institucional.
INSERT INTO FACULTADES (ID_FACULTAD, NOMBRE) 
VALUES (3, 'Facultad de Ciencias de la Salud');

-- B.2. Eliminar la facultad recién insertada en el punto anterior.
-- Propósito: Deshacer la creación asegurando que no queden referencias huérfanas.
DELETE FROM FACULTADES 
WHERE ID_FACULTAD = 3;

-- B.3. Verificar mediante una consulta SELECT que la facultad fue eliminada correctamente.
-- Propósito: Confirmar la eliminación; debe retornar 0 registros.
SELECT * 
FROM FACULTADES 
WHERE ID_FACULTAD = 3;

-- B.4. Insertar un nuevo estudiante en la tabla USUARIOS (recuerda asignar el ID_ROL correspondiente a estudiante = 1).
-- Propósito: Registro de un nuevo alumno en la plataforma de admisiones.
INSERT INTO USUARIOS (ID_USUARIO, NOMBRE, APELLIDO, SEMESTRE, ID_ROL) 
VALUES (22, 'Carlos', 'Gómez', 1, 1);

-- B.5. Verificar que el nuevo registro del estudiante se haya guardado correctamente.
-- Propósito: Comprobar la persistencia del estudiante recién insertado.
SELECT * 
FROM USUARIOS 
WHERE ID_USUARIO = 22;

-- B.6. Actualizar el semestre del estudiante con ID_USUARIO = 22 a semestre 4.
-- Propósito: Modificación de atributos por homologación o avance curricular.
UPDATE USUARIOS 
SET SEMESTRE = 4 
WHERE ID_USUARIO = 22;

-- B.7. Eliminar el registro del estudiante ingresado en el punto 4.
-- Propósito: Limpieza de registros de prueba para mantener la integridad de la base.
DELETE FROM USUARIOS 
WHERE ID_USUARIO = 22;

-- B.8. Verificar que el registro del estudiante haya sido eliminado de la base de datos.
-- Propósito: Comprobar que no exista el registro con ID_USUARIO = 22 (retorna 0 filas).
SELECT * 
FROM USUARIOS 
WHERE ID_USUARIO = 22;


-- =============================================================================
-- BLOQUE C: CRUCES RELACIONALES Y CARTELERAS (INNER JOIN)
-- =============================================================================

-- C.1. Mostrar cada carrera junto con el nombre de su facultad.
-- Propósito: Mapeo estructural de programas académicos y sus respectivas facultades.
SELECT 
    c.ID_CARRERA, 
    c.NOMBRE AS CARRERA, 
    f.NOMBRE AS FACULTAD
FROM CARRERAS c
INNER JOIN FACULTADES f ON c.ID_FACULTAD = f.ID_FACULTAD
ORDER BY f.NOMBRE, c.NOMBRE;

-- C.2. Mostrar el nombre de solo los usuarios que tienen rol de estudiante.
-- Propósito: Filtrado relacional para identificar al estamento estudiantil activo.
SELECT 
    u.ID_USUARIO, 
    u.NOMBRE, 
    u.APELLIDO, 
    r.NOMBRE AS ROL
FROM USUARIOS u
INNER JOIN ROLES r ON u.ID_ROL = r.ID_ROL
WHERE r.NOMBRE = 'Estudiante'
ORDER BY u.APELLIDO, u.NOMBRE;

-- C.3. Mostrar el nombre de solo los usuarios que tienen rol de profesor.
-- Propósito: Directorio institucional del cuerpo profesoral mediante cruce de roles.
SELECT 
    u.ID_USUARIO, 
    u.NOMBRE, 
    u.APELLIDO, 
    r.NOMBRE AS ROL
FROM USUARIOS u
INNER JOIN ROLES r ON u.ID_ROL = r.ID_ROL
WHERE r.NOMBRE = 'Profesor'
ORDER BY u.APELLIDO, u.NOMBRE;

-- C.4. Mostrar los cursos matriculados por cada estudiante (nombre del estudiante y nombre del curso).
-- Propósito: Seguimiento de carga académica cursada por cada estudiante.
SELECT DISTINCT 
    u.ID_USUARIO, 
    (u.NOMBRE || ' ' || u.APELLIDO) AS ESTUDIANTE, 
    cur.ID_CURSO,
    cur.NOMBRE AS CURSO
FROM CURSOS_ESTUDIANTES ce
INNER JOIN USUARIOS u ON ce.ID_USUARIO = u.ID_USUARIO
INNER JOIN CALENDARIO_CURSOS cc ON ce.ID_CALENDARIO = cc.ID_CALENDARIO
INNER JOIN CURSOS cur ON cc.ID_CURSO = cur.ID_CURSO
ORDER BY ESTUDIANTE, CURSO;

-- C.5. Mostrar todos los cursos programados junto con el nombre del salón y el nombre del edificio donde se dictan.
-- Propósito: Control de infraestructura física y distribución espacial de clases.
SELECT 
    cc.ID_CALENDARIO, 
    cur.NOMBRE AS CURSO, 
    cc.DIA, 
    cc.HORA_INICIO, 
    cc.HORA_FIN, 
    s.NOMBRE AS SALON, 
    e.NOMBRE AS EDIFICIO
FROM CALENDARIO_CURSOS cc
INNER JOIN CURSOS cur ON cc.ID_CURSO = cur.ID_CURSO
INNER JOIN SALONES s ON cc.ID_SALON = s.ID_SALON
INNER JOIN EDIFICIOS e ON s.ID_EDIFICIO = e.ID_EDIFICIO
ORDER BY e.NOMBRE, s.NOMBRE, cc.DIA, cc.HORA_INICIO;

-- C.6. Generar la cartelera de programación para el día Martes mostrando: nombre del curso, 
-- hora de inicio, hora de fin, nombre del salón, nombre del edificio y nombre completo del profesor que lo dicta.
-- Propósito: Cartelera operativa de aulas y logística docente para la jornada del martes.
SELECT 
    cur.NOMBRE AS CURSO, 
    cc.HORA_INICIO, 
    cc.HORA_FIN, 
    s.NOMBRE AS SALON, 
    e.NOMBRE AS EDIFICIO, 
    (u.NOMBRE || ' ' || u.APELLIDO) AS PROFESOR
FROM CALENDARIO_CURSOS cc
INNER JOIN CURSOS cur ON cc.ID_CURSO = cur.ID_CURSO
INNER JOIN SALONES s ON cc.ID_SALON = s.ID_SALON
INNER JOIN EDIFICIOS e ON s.ID_EDIFICIO = e.ID_EDIFICIO
INNER JOIN USUARIOS u ON cc.ID_PROFESOR = u.ID_USUARIO
WHERE cc.DIA = 'Martes'
ORDER BY cc.HORA_INICIO, cur.NOMBRE;

-- C.7. Mostrar el horario completo de un estudiante específico (días, horas, cursos y salones).
-- Ejemplo aplicado al estudiante con ID_USUARIO = 17 (Franziska Doppler).
-- Propósito: Generación de horario individual para estudiante.
SELECT 
    (u.NOMBRE || ' ' || u.APELLIDO) AS ESTUDIANTE, 
    cc.DIA, 
    cc.HORA_INICIO, 
    cc.HORA_FIN, 
    cur.NOMBRE AS CURSO, 
    s.NOMBRE AS SALON, 
    e.NOMBRE AS EDIFICIO
FROM CURSOS_ESTUDIANTES ce
INNER JOIN USUARIOS u ON ce.ID_USUARIO = u.ID_USUARIO
INNER JOIN CALENDARIO_CURSOS cc ON ce.ID_CALENDARIO = cc.ID_CALENDARIO
INNER JOIN CURSOS cur ON cc.ID_CURSO = cur.ID_CURSO
INNER JOIN SALONES s ON cc.ID_SALON = s.ID_SALON
INNER JOIN EDIFICIOS e ON s.ID_EDIFICIO = e.ID_EDIFICIO
WHERE u.ID_USUARIO = 17
ORDER BY CASE cc.DIA 
    WHEN 'Lunes' THEN 1 
    WHEN 'Martes' THEN 2 
    WHEN 'Miércoles' THEN 3 
    WHEN 'Miercoles' THEN 3 
    WHEN 'Jueves' THEN 4 
    WHEN 'Viernes' THEN 5 
    WHEN 'Sábado' THEN 6 
    WHEN 'Sabado' THEN 6 
    ELSE 7 END, cc.HORA_INICIO;

-- C.8. Listar los profesores que dictan cursos en general y los profesores que tienen cursos ofertados en el calendario.
-- Propósito: Auditoría docente de asignación de carga horaria en el periodo académico.
SELECT 
    u.ID_USUARIO, 
    (u.NOMBRE || ' ' || u.APELLIDO) AS PROFESOR,
    COUNT(cc.ID_CALENDARIO) AS TOTAL_SECCIONES_ASIGNADAS
FROM USUARIOS u
LEFT JOIN CALENDARIO_CURSOS cc ON u.ID_USUARIO = cc.ID_PROFESOR
WHERE u.ID_ROL = 2
GROUP BY u.ID_USUARIO, u.NOMBRE, u.APELLIDO
ORDER BY TOTAL_SECCIONES_ASIGNADAS DESC;

-- C.9. Mostrar los profesores junto con los nombres de los cursos ofertados que orientan.
-- Propósito: Catálogo docente por asignatura ofertada sin duplicaciones innecesarias.
SELECT DISTINCT 
    (u.NOMBRE || ' ' || u.APELLIDO) AS PROFESOR, 
    cur.ID_CURSO,
    cur.NOMBRE AS CURSO_OFERTADO
FROM USUARIOS u
INNER JOIN CALENDARIO_CURSOS cc ON u.ID_USUARIO = cc.ID_PROFESOR
INNER JOIN CURSOS cur ON cc.ID_CURSO = cur.ID_CURSO
ORDER BY PROFESOR, CURSO_OFERTADO;


-- =============================================================================
-- BLOQUE D: AUDITORÍA DE REGISTROS HUÉRFANOS (LEFT JOIN / SUBCONSULTAS)
-- =============================================================================

-- D.1. Identificar los estudiantes registrados que no tienen ningún curso matriculado en CURSOS_ESTUDIANTES.
-- Propósito: Detectar deserción temprana, alumnos en pausa académica o fallas en el proceso de matrícula.
SELECT 
    u.ID_USUARIO, 
    (u.NOMBRE || ' ' || u.APELLIDO) AS ESTUDIANTE, 
    u.SEMESTRE
FROM USUARIOS u
LEFT JOIN CURSOS_ESTUDIANTES ce ON u.ID_USUARIO = ce.ID_USUARIO
WHERE u.ID_ROL = 1 
  AND ce.ID_USUARIO IS NULL;

-- D.2. Detectar qué cursos existen en el catálogo general (CURSOS) pero no tienen ningún horario programado
-- en CALENDARIO_CURSOS (mostrar ID y nombre del curso).
-- Propósito: Inventario de asignaturas inactivas que no se abrieron en el semestre actual.
SELECT 
    c.ID_CURSO, 
    c.NOMBRE AS CURSO
FROM CURSOS c
LEFT JOIN CALENDARIO_CURSOS cc ON c.ID_CURSO = cc.ID_CURSO
WHERE cc.ID_CURSO IS NULL
ORDER BY c.NOMBRE;

-- D.3. Mostrar los cursos que existen en el sistema pero que no tienen ningún estudiante matriculado.
-- Propósito: Asignaturas sin demanda efectiva (cursos no ofertados + cursos ofertados con matrícula cero).
SELECT 
    c.ID_CURSO, 
    c.NOMBRE AS CURSO
FROM CURSOS c
LEFT JOIN CALENDARIO_CURSOS cc ON c.ID_CURSO = cc.ID_CURSO
LEFT JOIN CURSOS_ESTUDIANTES ce ON cc.ID_CALENDARIO = ce.ID_CALENDARIO
GROUP BY c.ID_CURSO, c.NOMBRE
HAVING COUNT(ce.ID_USUARIO) = 0
ORDER BY c.NOMBRE;

-- D.4. Identificar los cursos que sí están ofertados en CALENDARIO_CURSOS pero que no tienen estudiantes matriculados.
-- Propósito: Detectar cursos que generaron costo de programación pero no abrieron estudiantes (candidatos a cierre de grupo).
SELECT DISTINCT 
    c.ID_CURSO, 
    c.NOMBRE AS CURSO
FROM CURSOS c
INNER JOIN CALENDARIO_CURSOS cc ON c.ID_CURSO = cc.ID_CURSO
LEFT JOIN CURSOS_ESTUDIANTES ce ON cc.ID_CALENDARIO = ce.ID_CALENDARIO
GROUP BY c.ID_CURSO, c.NOMBRE
HAVING COUNT(ce.ID_USUARIO) = 0
ORDER BY c.NOMBRE;


-- =============================================================================
-- BLOQUE E: AGREGACIONES, ESTADÍSTICAS Y CUPOS (GROUP BY / HAVING)
-- =============================================================================

-- E.1. Contar cuántos estudiantes existen en total en la universidad.
-- Propósito: Población estudiantil total registrada (ID_ROL = 1).
SELECT COUNT(*) AS TOTAL_ESTUDIANTES 
FROM USUARIOS 
WHERE ID_ROL = 1;

-- E.2. Mostrar en una sola consulta el total de profesores y el total de estudiantes registrados.
-- Propósito: Resumen demográfico institucional y ratio docente/estudiante.
SELECT 
    SUM(CASE WHEN ID_ROL = 2 THEN 1 ELSE 0 END) AS TOTAL_PROFESORES,
    SUM(CASE WHEN ID_ROL = 1 THEN 1 ELSE 0 END) AS TOTAL_ESTUDIANTES
FROM USUARIOS;

-- E.3. Calcular el promedio del semestre en el que se encuentran los estudiantes.
-- Propósito: Nivel de madurez y avance curricular de la cohorte universitaria.
SELECT ROUND(AVG(SEMESTRE), 2) AS PROMEDIO_SEMESTRE 
FROM USUARIOS 
WHERE ID_ROL = 1;

-- E.4. Mostrar el estudiante (o estudiantes) que cursa el semestre más alto.
-- Propósito: Identificar estudiantes en fase terminal de carrera o próximos a graduarse.
SELECT 
    ID_USUARIO, 
    NOMBRE, 
    APELLIDO, 
    SEMESTRE
FROM USUARIOS
WHERE ID_ROL = 1 
  AND SEMESTRE = (SELECT MAX(SEMESTRE) FROM USUARIOS WHERE ID_ROL = 1);

-- E.5. Mostrar la cantidad de cursos ofertados por cada facultad.
-- Propósito: Comparativa de oferta académica entre facultades.
SELECT 
    f.ID_FACULTAD,
    f.NOMBRE AS FACULTAD, 
    COUNT(DISTINCT cc.ID_CURSO) AS CURSOS_DISTINTOS_OFERTADOS,
    COUNT(cc.ID_CALENDARIO) AS TOTAL_SECCIONES_OFERTADAS
FROM FACULTADES f
LEFT JOIN CURSOS c ON f.ID_FACULTAD = c.ID_FACULTAD
LEFT JOIN CALENDARIO_CURSOS cc ON c.ID_CURSO = cc.ID_CURSO
GROUP BY f.ID_FACULTAD, f.NOMBRE;

-- E.6. Mostrar las facultades que tienen más de 3 carreras asociadas.
-- Propósito: Detección de facultades multidisciplinares de gran tamaño (> 3 programas).
-- Nota analítica: En esta base, Ingeniería tiene 3 carreras y Humanidades 1, por lo que > 3 retorna 0 filas.
SELECT 
    f.ID_FACULTAD, 
    f.NOMBRE AS FACULTAD, 
    COUNT(c.ID_CARRERA) AS TOTAL_CARRERAS
FROM FACULTADES f
INNER JOIN CARRERAS c ON f.ID_FACULTAD = c.ID_FACULTAD
GROUP BY f.ID_FACULTAD, f.NOMBRE
HAVING COUNT(c.ID_CARRERA) > 3;

-- E.7. Mostrar la cantidad de estudiantes matriculados por cada carrera.
-- Propósito: Distribución de la matrícula institucional por programa de pregrado.
SELECT 
    c.ID_CARRERA, 
    c.NOMBRE AS CARRERA, 
    COUNT(ce.ID_USUARIO) AS TOTAL_ESTUDIANTES
FROM CARRERAS c
LEFT JOIN CARRERAS_ESTUDIANTES ce ON c.ID_CARRERA = ce.ID_CARRERA
GROUP BY c.ID_CARRERA, c.NOMBRE
ORDER BY TOTAL_ESTUDIANTES DESC;

-- E.8. Identificar la carrera con mayor cantidad de estudiantes matriculados.
-- Propósito: Programa líder en demanda y captación estudiantil.
SELECT 
    c.ID_CARRERA, 
    c.NOMBRE AS CARRERA, 
    COUNT(ce.ID_USUARIO) AS TOTAL_ESTUDIANTES
FROM CARRERAS c
INNER JOIN CARRERAS_ESTUDIANTES ce ON c.ID_CARRERA = ce.ID_CARRERA
GROUP BY c.ID_CARRERA, c.NOMBRE
ORDER BY TOTAL_ESTUDIANTES DESC
LIMIT 1;

-- E.9. Mostrar el edificio con mayor cantidad de salones registrados.
-- Propósito: Infraestructura física con mayor concentración de espacios docentes.
SELECT 
    e.ID_EDIFICIO, 
    e.NOMBRE AS EDIFICIO, 
    COUNT(s.ID_SALON) AS TOTAL_SALONES
FROM EDIFICIOS e
INNER JOIN SALONES s ON e.ID_EDIFICIO = s.ID_EDIFICIO
GROUP BY e.ID_EDIFICIO, e.NOMBRE
ORDER BY TOTAL_SALONES DESC
LIMIT 1;

-- E.10. Mostrar el total de cursos ofertados que orienta cada docente e identificar a los profesores que dictan más cursos.
-- Propósito: Monitoreo de carga laboral y asignación académica docente.
SELECT 
    u.ID_USUARIO, 
    (u.NOMBRE || ' ' || u.APELLIDO) AS PROFESOR, 
    COUNT(cc.ID_CALENDARIO) AS TOTAL_CURSOS_OFERTADOS
FROM USUARIOS u
INNER JOIN CALENDARIO_CURSOS cc ON u.ID_USUARIO = cc.ID_PROFESOR
GROUP BY u.ID_USUARIO, u.NOMBRE, u.APELLIDO
ORDER BY TOTAL_CURSOS_OFERTADOS DESC;

-- E.11. Mostrar el número de matrículas realizadas por cada estudiante.
-- Propósito: Intensidad académica por estudiante (número de secciones inscritas).
SELECT 
    u.ID_USUARIO, 
    (u.NOMBRE || ' ' || u.APELLIDO) AS ESTUDIANTE, 
    COUNT(ce.ID_CALENDARIO) AS TOTAL_MATRICULAS
FROM USUARIOS u
LEFT JOIN CURSOS_ESTUDIANTES ce ON u.ID_USUARIO = ce.ID_USUARIO
WHERE u.ID_ROL = 1
GROUP BY u.ID_USUARIO, u.NOMBRE, u.APELLIDO
ORDER BY TOTAL_MATRICULAS DESC;

-- E.12. Listar los estudiantes que están matriculados en menos de 10 cursos.
-- Propósito: Identificar estudiantes con carga académica baja o en riesgo de sub-matrícula.
SELECT 
    u.ID_USUARIO, 
    (u.NOMBRE || ' ' || u.APELLIDO) AS ESTUDIANTE, 
    COUNT(ce.ID_CALENDARIO) AS TOTAL_MATRICULAS
FROM USUARIOS u
LEFT JOIN CURSOS_ESTUDIANTES ce ON u.ID_USUARIO = ce.ID_USUARIO
WHERE u.ID_ROL = 1
GROUP BY u.ID_USUARIO, u.NOMBRE, u.APELLIDO
HAVING COUNT(ce.ID_CALENDARIO) < 10
ORDER BY TOTAL_MATRICULAS ASC;

-- E.13. Identificar el curso con mayor cantidad de matrículas (inscripciones) y el curso con mayor cantidad de estudiantes únicos.
-- Consulta 13.a: Mayor volumen de inscripciones brutas (secciones acumuladas).
SELECT 
    c.ID_CURSO, 
    c.NOMBRE AS CURSO, 
    COUNT(ce.ID_USUARIO) AS TOTAL_INSCRIPCIONES
FROM CURSOS c
INNER JOIN CALENDARIO_CURSOS cc ON c.ID_CURSO = cc.ID_CURSO
INNER JOIN CURSOS_ESTUDIANTES ce ON cc.ID_CALENDARIO = ce.ID_CALENDARIO
GROUP BY c.ID_CURSO, c.NOMBRE
ORDER BY TOTAL_INSCRIPCIONES DESC
LIMIT 1;

-- Consulta 13.b: Mayor cantidad de estudiantes únicos inscritos en la materia.
SELECT 
    c.ID_CURSO, 
    c.NOMBRE AS CURSO, 
    COUNT(DISTINCT ce.ID_USUARIO) AS ESTUDIANTES_UNICOS
FROM CURSOS c
INNER JOIN CALENDARIO_CURSOS cc ON c.ID_CURSO = cc.ID_CURSO
INNER JOIN CURSOS_ESTUDIANTES ce ON cc.ID_CALENDARIO = ce.ID_CALENDARIO
GROUP BY c.ID_CURSO, c.NOMBRE
ORDER BY ESTUDIANTES_UNICOS DESC
LIMIT 1;

-- E.14. Análisis de Demanda y Cupos:
-- Calcular cuántos estudiantes están inscritos actualmente en cada sección programada en CALENDARIO_CURSOS.
-- Mostrar el ID_CALENDARIO, nombre del curso, día, CUPO máximo y cantidad de inscritos, filtrando únicamente
-- las secciones que tengan 5 o más estudiantes inscritos.
-- Propósito: Detección de secciones de alta demanda para gestión de capacidad y asignación de salones.
SELECT 
    cc.ID_CALENDARIO, 
    c.NOMBRE AS CURSO, 
    cc.DIA, 
    cc.CUPO AS CUPO_MAXIMO, 
    COUNT(ce.ID_USUARIO) AS TOTAL_INSCRITOS,
    ROUND((COUNT(ce.ID_USUARIO) * 100.0 / cc.CUPO), 2) AS PORCENTAJE_OCUPACION
FROM CALENDARIO_CURSOS cc
INNER JOIN CURSOS c ON cc.ID_CURSO = c.ID_CURSO
LEFT JOIN CURSOS_ESTUDIANTES ce ON cc.ID_CALENDARIO = ce.ID_CALENDARIO
GROUP BY cc.ID_CALENDARIO, c.NOMBRE, cc.DIA, cc.CUPO
HAVING COUNT(ce.ID_USUARIO) >= 5
ORDER BY TOTAL_INSCRITOS DESC, cc.ID_CALENDARIO;


-- =============================================================================
-- PARTE II: RETOS INTEGRADORES E INTELIGENCIA ARTIFICIAL
-- =============================================================================

-- RETO INTEGRADOR 1: Carga Académica por Carrera (Agregación Múltiple)
-- Objetivo: Obtener un resumen consolidado por cada carrera que muestre:
--   - Nombre de la carrera
--   - Nombre de su facultad
--   - Total de cursos que componen su malla curricular (CURSOS_CARRERAS)
--   - Número de estudiantes matriculados en dicha carrera (CARRERAS_ESTUDIANTES)
--
-- Nota técnica: Al unir dos tablas de relación muchos a muchos simultáneamente con respecto a CARRERAS,
-- un simple COUNT() produciría un producto cartesiano (M * N). Por ello, se utiliza COUNT(DISTINCT ...)
-- o subconsultas/CTEs modulares para garantizar conteos matemáticamente exactos.

-- Opción A: Mediante COUNT(DISTINCT ...)
SELECT 
    c.ID_CARRERA,
    c.NOMBRE AS CARRERA,
    f.NOMBRE AS FACULTAD,
    COUNT(DISTINCT cc.ID_CURSO) AS TOTAL_CURSOS_MALLA,
    COUNT(DISTINCT ce.ID_USUARIO) AS TOTAL_ESTUDIANTES_MATRICULADOS
FROM CARRERAS c
INNER JOIN FACULTADES f ON c.ID_FACULTAD = f.ID_FACULTAD
LEFT JOIN CURSOS_CARRERAS cc ON c.ID_CARRERA = cc.ID_CARRERA
LEFT JOIN CARRERAS_ESTUDIANTES ce ON c.ID_CARRERA = ce.ID_CARRERA
GROUP BY c.ID_CARRERA, c.NOMBRE, f.NOMBRE
ORDER BY c.ID_CARRERA;

-- Opción B: Mediante Common Table Expressions (CTEs) - Patrón de Alto Rendimiento
WITH MallaCurricular AS (
    SELECT ID_CARRERA, COUNT(ID_CURSO) AS TOTAL_CURSOS_MALLA
    FROM CURSOS_CARRERAS
    GROUP BY ID_CARRERA
),
MatriculaEstudiantes AS (
    SELECT ID_CARRERA, COUNT(ID_USUARIO) AS TOTAL_ESTUDIANTES_MATRICULADOS
    FROM CARRERAS_ESTUDIANTES
    GROUP BY ID_CARRERA
)
SELECT 
    c.ID_CARRERA,
    c.NOMBRE AS CARRERA,
    f.NOMBRE AS FACULTAD,
    COALESCE(mc.TOTAL_CURSOS_MALLA, 0) AS TOTAL_CURSOS_MALLA,
    COALESCE(me.TOTAL_ESTUDIANTES_MATRICULADOS, 0) AS TOTAL_ESTUDIANTES_MATRICULADOS
FROM CARRERAS c
INNER JOIN FACULTADES f ON c.ID_FACULTAD = f.ID_FACULTAD
LEFT JOIN MallaCurricular mc ON c.ID_CARRERA = mc.ID_CARRERA
LEFT JOIN MatriculaEstudiantes me ON c.ID_CARRERA = me.ID_CARRERA
ORDER BY c.ID_CARRERA;


-- RETO INTEGRADOR 2: Auditoría Text-to-SQL con el Agente de Antigravity (IA / MCP)
-- Prompt en lenguaje natural solicitado al Agente:
-- "Identifica qué estudiantes tienen cruces de horario (dos clases el mismo día y a la misma hora) en university_db"
--
-- Consulta SQL generada por el Agente de IA:
SELECT 
    u.ID_USUARIO,
    (u.NOMBRE || ' ' || u.APELLIDO) AS ESTUDIANTE,
    cc1.DIA,
    cc1.HORA_INICIO,
    cc1.HORA_FIN,
    c1.NOMBRE AS CURSO_1,
    cc1.ID_CALENDARIO AS SECCION_1,
    c2.NOMBRE AS CURSO_2,
    cc2.ID_CALENDARIO AS SECCION_2
FROM CURSOS_ESTUDIANTES ce1
INNER JOIN CURSOS_ESTUDIANTES ce2 
    ON ce1.ID_USUARIO = ce2.ID_USUARIO 
    AND ce1.ID_CALENDARIO < ce2.ID_CALENDARIO
INNER JOIN CALENDARIO_CURSOS cc1 ON ce1.ID_CALENDARIO = cc1.ID_CALENDARIO
INNER JOIN CALENDARIO_CURSOS cc2 ON ce2.ID_CALENDARIO = cc2.ID_CALENDARIO
INNER JOIN CURSOS c1 ON cc1.ID_CURSO = c1.ID_CURSO
INNER JOIN CURSOS c2 ON cc2.ID_CURSO = c2.ID_CURSO
INNER JOIN USUARIOS u ON ce1.ID_USUARIO = u.ID_USUARIO
WHERE cc1.DIA = cc2.DIA
  AND cc1.HORA_INICIO = cc2.HORA_INICIO
ORDER BY ESTUDIANTE, cc1.DIA, cc1.HORA_INICIO;

/*
================================================================================
ANÁLISIS CRÍTICO DEL RETO 2 (AUDITORÍA TÉCNICA TEXT-TO-SQL):
--------------------------------------------------------------------------------
1. Control de Auto-Comparación y Duplicidad:
   El agente implementó exitosamente la condición `ce1.ID_CALENDARIO < ce2.ID_CALENDARIO`.
   - Si hubiese omitido la restricción o usado `=`, cada clase se compararía consigo misma,
     generando falsos positivos en el 100% de los estudiantes inscritos.
   - Si hubiese utilizado `<>`, cada colisión aparecería duplicada en sentido inverso 
     (Curso A vs Curso B, y Curso B vs Curso A). La desigualdad estricta `<` garantiza 
     unicidad canónica en las parejas detectadas.

2. Tratamiento Temporal (String Matching vs. Solapamiento de Intervalos):
   - En SQLite las horas están almacenadas como cadenas formateadas en 12 horas ('08:00 AM', '02:00 PM').
   - El agente utilizó igualdad directa `cc1.HORA_INICIO = cc2.HORA_INICIO`. Esto es sintácticamente 
     correcto y muy eficiente en university.db porque los bloques horarios son uniformes de 2 horas.
   - Limitación identificada: Si existieran clases con horarios no alineados (ejemplo: una clase de 08:00 a 11:00
     y otra de 09:00 a 11:00), una simple igualdad de cadenas no capturaría el cruce parcial. En un entorno
     de producción se recomienda transformar las horas a formato ISO-24H (HH:MM:SS) o enteros en minutos
     para evaluar solapamiento por intervalos: (Inicio1 < Fin2 AND Fin1 > Inicio2).

3. Impacto en Gestión Académica:
   La consulta evidencia cruces de horario severos en estudiantes avanzados como Jonas Kahnwald, Bartosz Tiedemann
   y Franziska Doppler. Esto fundamenta la necesidad de implementar reglas de negocio a nivel de trigger o
   validación en el módulo de matrícula web para impedir que un alumno registre dos secciones simultáneas.
================================================================================
*/
