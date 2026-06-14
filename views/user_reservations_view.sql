--------------------------------------------------
            --VISTA my_reservations--
--------------------------------------------------

--Crear la vista
CREATE OR REPLACE VIEW my_reservations AS 
SELECT 
    l.SIGNATURE,
    l.USER_ID, 
    l.STOPDATE,
    l.TOWN,
    l.PROVINCE,
    l.TYPE,
    l.TIME, 
    l.RETURN
FROM loans l
WHERE l.USER_ID = USER
AND   l.TYPE = 'R';

-- Disparador para insertar una reserva
CREATE OR REPLACE TRIGGER insertar_Reserva
INSTEAD OF INSERT ON my_reservations
FOR EACH ROW
DECLARE
    t_disponibles NUMBER;
BEGIN
    -- Verificar si hay copias disponibles
    SELECT COUNT(*) INTO t_disponibles
    FROM copies c
    WHERE c.ISBN = (SELECT ISBN FROM copies WHERE SIGNATURE = :NEW.SIGNATURE)
    AND c.SIGNATURE NOT IN (SELECT SIGNATURE FROM loans WHERE RETURN IS NULL);

    -- Si hay disponibles, insertar 
    IF t_disponibles > 0 THEN
        INSERT INTO loans(SIGNATURE, USER_ID, STOPDATE, TOWN, PROVINCE, TYPE, TIME, RETURN)
        VALUES(:NEW.SIGNATURE, :NEW.USER_ID, SYSDATE, :NEW.TOWN, :NEW.PROVINCE, :NEW.TYPE, :NEW.TIME, NULL);
    ELSE
        RAISE_APPLICATION_ERROR(-20001, 'No se puede insertar una nueva reserva');
    END IF;
END;


-- Disparador para actualizar en la reserva
CREATE OR REPLACE TRIGGER actualizar_reserva
INSTEAD OF UPDATE ON my_reservations
FOR EACH ROW
BEGIN
    -- Primero hacer que solo se pueda cambiar la fecha
    IF :NEW.SIGNATURE != :OLD.SIGNATURE OR :NEW.USER_ID != :OLD.USER_ID OR :NEW.TOWN != :OLD.TOWN OR :NEW.PROVINCE != :OLD.PROVINCE OR :NEW.TYPE != :OLD.TYPE THEN
        RAISE_APPLICATION_ERROR(-20001, 'Solo se puede modificar la fecha');
    END IF;

    -- Verificar la disponibilidad y actualizar la fecha
    UPDATE loans
    SET STOPDATE = :NEW.STOPDATE
    WHERE SIGNATURE = :OLD.SIGNATURE 
    AND USER_ID = :OLD.USER_ID 
    AND EXISTS (
        SELECT 1 FROM copies c
        WHERE c.ISBN = (SELECT ISBN FROM copies WHERE SIGNATURE = :OLD.SIGNATURE)
        AND c.SIGNATURE NOT IN (SELECT SIGNATURE FROM loans WHERE RETURN IS NULL)
    );
END;


--Disparador para eliminar las reservas
CREATE OR REPLACE TRIGGER eliminar_reserva
INSTEAD OF DELETE ON my_reservations
FOR EACH ROW
BEGIN
    DELETE FROM loans WHERE SIGNATURE = :OLD.SIGNATURE AND USER_ID = USER; 
END;






UPDATE my_reservations
SET STOPDATE = TO_DATE('2022-02-15', 'YYYY-MM-DD')
WHERE SIGNATURE = 'C001' AND USER_ID = 'FSDB158';




