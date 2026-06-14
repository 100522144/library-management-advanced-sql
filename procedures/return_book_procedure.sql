-----------------------------------------------------------------------
                --PROCEDIMIENTO HACER DEVOLUCIÓN--
-----------------------------------------------------------------------

CREATE OR REPLACE PROCEDURE registrar_devolucion (
    p_signature CHAR
) IS
    v_user_id         users.user_id%TYPE := USER;
    v_stopdate        DATE;
    v_dias_prestamo   NUMBER;
    v_existe          NUMBER;
BEGIN
    --Comprobra que exista un prestamo 
    SELECT COUNT (*) INTO v_existe
    FROM loans
    WHERE SIGNATURE = p_signature AND RETURN IS NULL;
    --Si no existe
    IF v_existe = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No existe préstamo activo con esa firma.');
        RETURN;
    END IF; 

    -- Obtener el usuario y fecha de inicio del préstamo activo
    SELECT user_id, stopdate
    INTO v_user_id, v_stopdate
    FROM loans
    WHERE signature = p_signature AND return IS NULL;

    -- Actualizar la devolución
    UPDATE loans
    SET return = SYSDATE
    WHERE signature = p_signature AND return IS NULL;

    -- Calcular los días transcurridos
    v_dias_prestamo := SYSDATE - v_stopdate;

    -- Si han pasado más de 14 días, sancionar
    IF v_dias_prestamo > 14 THEN
        UPDATE users
        SET ban_up2 = SYSDATE + 30
        WHERE user_id = v_user_id;

        DBMS_OUTPUT.PUT_LINE('Devolución registrada. El usuario ha sido sancionado.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Devolución registrada correctamente.');
    END IF;

 
END registrar_devolucion;
/



