--------------------------------------------------
                --CONSULTA BOREBOOKS--
--------------------------------------------------

-- Subconsulta para obtener los libros con ediciones en al menos tres idiomas
WITH libros_idiomas AS (
    SELECT TITLE, AUTHOR
    FROM Editions
    GROUP BY TITLE, AUTHOR
    HAVING COUNT(DISTINCT LANGUAGE) >= 3
),  
-- Subconsulta para obtener las copias no prestadas
copias_no_prestadas AS (
    SELECT c.ISBN
    FROM Copies c
    LEFT JOIN Loans l ON c.SIGNATURE = l.SIGNATURE
    WHERE l.SIGNATURE IS NULL
)
-- Seleccionamos los libros que cumplen con las condiciones
SELECT DISTINCT b.TITLE, b.AUTHOR
FROM books b
JOIN libros_idiomas li ON b.TITLE = li.TITLE AND b.AUTHOR = li.AUTHOR
JOIN Editions e ON b.TITLE = e.TITLE AND b.AUTHOR = e.AUTHOR
JOIN copias_no_prestadas cnp ON e.ISBN = cnp.ISBN
LEFT JOIN Copies c ON e.ISBN = c.ISBN
LEFT JOIN Loans l ON c.SIGNATURE = l.SIGNATURE
GROUP BY b.TITLE, b.AUTHOR
HAVING COUNT(DISTINCT e.LANGUAGE) >= 3
   AND COUNT(l.SIGNATURE) = 0;



