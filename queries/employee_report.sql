--------------------------------------------------
            --CONSULTA INFORME EMPLEADOS--
--------------------------------------------------
--Subconsulta para obtener la información de los conductores
WITH info_conductor AS (
    SELECT PASSPORT,
           FULLNAME,
           FLOOR((SYSDATE - BIRTHDATE)/365)  AS EDAD,
           FLOOR((SYSDATE - CONT_START)/365) AS ANTIGUEDAD
    FROM drivers
),
--Subconsulta para obtener los años en los que el conductor ha trabajado
anios_trabajando AS (
    SELECT PASSPORT, 
           COUNT(DISTINCT EXTRACT(YEAR FROM TASKDATE)) AS ANIOS_ACTIVOS
    FROM assign_drv
    GROUP BY PASSPORT
),
--Subconsulta para calcular el numero total de paradas de un conductor
paradas_totales AS (
    SELECT PASSPORT,
           COUNT(DISTINCT TASKDATE) AS TOTAL_PARADAS
    FROM services
    GROUP BY PASSPORT
),
--Subconsulta para el numero medio de paradas en un año
media_paradas AS (
    SELECT p.PASSPORT,
           (TOTAL_PARADAS / NULLIF(ANIOS_ACTIVOS, 0)) AS MEDIA_PARADAS_ANIO
    FROM paradas_totales p
    JOIN anios_trabajando t ON p.PASSPORT = t.PASSPORT
),
--Subconsulta obtener el numero de prestamos por conductor
numero_prestamos AS (
    SELECT s.PASSPORT,
           COUNT(DISTINCT l.STOPDATE) AS TOTAL_PRESTAMOS
    FROM services s
    JOIN loans l ON s.TOWN = l.TOWN
                 AND s.PROVINCE = l.PROVINCE
                 AND s.TASKDATE = l.STOPDATE
    GROUP BY s.PASSPORT
),
--Subconsulta para calcular el numero medio de prestamos por año
media_prestamos AS (
    SELECT c.PASSPORT,
           (TOTAL_PRESTAMOS/ NULLIF(ANIOS_ACTIVOS, 0)) AS MEDIA_PRESTAMOS_ANIO
    FROM numero_prestamos c
    JOIN anios_trabajando t ON c.PASSPORT = t.PASSPORT
),
--Subconsulta para contar el número de prestamos no devueltos
numero_prestamos_no_devueltos AS (
    SELECT s.PASSPORT,
           COUNT(DISTINCT l.STOPDATE) AS PRESTAMOS_NO_DEVUELTOS
    FROM services s
    JOIN loans l ON s.TOWN = l.TOWN
                 AND s.PROVINCE = l.PROVINCE
                 AND s.TASKDATE = l.STOPDATE
    WHERE l.RETURN IS NULL 
    GROUP BY s.PASSPORT
),
--Subconsulta para calcular el porcentaje de prestamos no devueltos
porcentaje_devoluciones AS (
    SELECT d.PASSPORT,
           (PRESTAMOS_NO_DEVUELTOS*100.0/NULLIF(TOTAL_PRESTAMOS,0)) AS PORCENTAJE_NO_DEVUELTOS
    FROM numero_prestamos_no_devueltos d
    JOIN numero_prestamos j ON d.PASSPORT = j.PASSPORT
)
--Proyección de la consulta: Resultado final
SELECT 
    f.FULLNAME,
    f.EDAD,
    f.ANTIGUEDAD,
    t.ANIOS_ACTIVOS,
    a.MEDIA_PARADAS_ANIO,
    b.MEDIA_PRESTAMOS_ANIO,
    c.PORCENTAJE_NO_DEVUELTOS
FROM info_conductor f
LEFT JOIN anios_trabajando t ON f.PASSPORT = t.PASSPORT
LEFT JOIN media_paradas a ON f.PASSPORT = a.PASSPORT
LEFT JOIN media_prestamos b ON f.PASSPORT = b.PASSPORT
LEFT JOIN porcentaje_devoluciones c ON f.PASSPORT = c.PASSPORT;








