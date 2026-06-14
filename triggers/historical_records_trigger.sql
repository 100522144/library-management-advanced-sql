--------------------------------------------------
            --DISPARADOR HISTORICOS--
--------------------------------------------------


CREATE OR REPLACE TRIGGER tablas_historicas
AFTER DELETE ON users
FOR EACH ROW
BEGIN
    --Insertar en la tabla historica del usuario
    INSERT INTO historic_user(H_USER_ID, H_ID_CARD, H_NAME, H_SURNAME1, H_SURNAME2,
                H_BIRTHDATE, H_TOWN, H_PROVINCE, H_ADDRESS, H_EMAIL, H_PHONE, H_TYPE)
    VALUES(:OLD.USER_ID,:OLD.ID_CARD, :OLD.NAME, :OLD.SURNAME1, :OLD.SURNAME2, :OLD.BIRTHDATE,
          :OLD.TOWN, :OLD.PROVINCE, :OLD.ADDRESS, :OLD.EMAIL, :OLD.PHONE, :OLD.TYPE);
    --Mover los datos de los loans del usuario a la tabla de historicos de préstamos
    INSERT INTO historic_loans(H_SIGNATURE, H_USER_ID, H_STOPDATE, H_TOWN, H_PROVINCE,
                H_TYPE, H_TIME, H_RETURN)
    SELECT SIGNATURE, USER_ID, STOPDATE, TOWN, PROVINCE, TYPE, TIME, RETURN
    FROM loans
    WHERE USER_ID = :OLD.USER_ID;
    --Eliminar prestamos del usuario 
    DELETE FROM loans WHERE USER_ID = :OLD.USER_ID;
END;
/