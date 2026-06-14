--------------------------------------------------
            --VISTA my_loans--
--------------------------------------------------

CREATE OR REPLACE VIEW my_loans AS
SELECT 
    l.SIGNATURE,
    l.USER_ID,
    l.STOPDATE,
    l.TYPE,
    l.TIME,
    l.RETURN,
    p.POST_DATE,
    p.TEXT AS POST,
    p.LIKES,
    P.DISLIKES
FROM loans l
LEFT JOIN posts P
ON l.SIGNATURE = p.SIGNATURE
AND l.USER_ID = p.USER_ID
AND l.STOPDATE = p.POST_DATE
WHERE l.USER_ID = USER
AND l.STOPDATE <= SYSDATE;

--Disparador para controlar los updates en la tabla
CREATE OR REPLACE TRIGGER actualizar_post
INSTEAD OF UPDATE ON my_loans
FOR EACH ROW
BEGIN
    -- Si el valor del post anterior no es nulo, solo actualizamos el texto y el post_date
    IF :OLD.POST IS NOT NULL THEN
        UPDATE posts
        SET TEXT = :NEW.POST,
            POST_DATE = SYSDATE
        WHERE SIGNATURE = :OLD.SIGNATURE
        AND USER_ID = :OLD.USER_ID
        AND STOPDATE = :OLD.STOPDATE;
    ELSE
        -- Si el valor anterior del post era nulo, insertamos un nuevo post con likes y dislikes inicializados a 0
        INSERT INTO posts(SIGNATURE, USER_ID, STOPDATE, POST_DATE, TEXT, LIKES, DISLIKES)
        VALUES (:OLD.SIGNATURE, :OLD.USER_ID, :OLD.STOPDATE, SYSDATE, :NEW.POST, 0, 0);
    END IF;
END;


--Disparador para no permitir insertar en la vista
CREATE OR REPLACE TRIGGER no_insertar
INSTEAD OF INSERT ON my_loans
BEGIN   
    RAISE_APPLICATION_ERROR(-20001, 'No se puede eliminar ni insertar ningún elemento en esta vista');
END;

--Disparador para no eliminar en la vista
CREATE OR REPLACE TRIGGER no_eliminar
INSTEAD OF DELETE ON my_loans
BEGIN
    RAISE_APPLICATION_ERROR(-20001, 'No se puede eliminar ningún elemento en esta vista');
END;
/







INSERT INTO my_loans (signature, user_id, stopdate, type, time, return, post_date, post, likes, dislikes)
VALUES ('sig1', 'FSDB158', SYSDATE, 'P', 10, NULL, SYSDATE, 'Nuevo post', 0, 0);




