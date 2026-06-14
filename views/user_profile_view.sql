--------------------------------------------------
            --VISTA my_data--
--------------------------------------------------

--Crear la vista seleccionando solo los campos necesarios
CREATE OR REPLACE VIEW my_data AS
SELECT 
    USER_ID,
    ID_CARD,
    NAME, 
    SURNAME1, 
    SURNAME2, 
    BIRTHDATE,
    ADDRESS,
    TOWN,
    PROVINCE,
    EMAIL,
    PHONE
FROM users
WHERE USER_ID = USER  --Usuario 

--Disparador para blouqear las modificaciones
CREATE OR REPLACE TRIGGER disparador_bloquear_modificaciones
INSTEAD OF INSERT OR UPDATE OR DELETE ON my_data
BEGIN
    RAISE_APPLICATION_ERROR(-20001, 'Operación no permitida: la vista es de solo lectura.');
END;
/