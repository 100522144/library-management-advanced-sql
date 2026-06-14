-----------------------------------------------------------------------
-- PROCEDIMIENTO INSERTAR PRÉSTAMOS --
-----------------------------------------------------------------------


CREATE OR REPLACE PROCEDURE Insertar_Prestamo(
    p_user_id   VARCHAR2,
    p_signature CHAR
) AS
    existe          NUMBER; 
    tiene_reserva   NUMBER;
    disponible      NUMBER;
    num_prestamos   NUMBER;
    sancionado      NUMBER; 
    existe_copia    NUMBER;
BEGIN

    -- Verificar que el usuario existe
    SELECT COUNT(*) INTO existe FROM users WHERE USER_ID = USER;
    IF existe = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'El usuario no existe');
    END IF;

    -- Verificar si la copia existe realmente
    SELECT COUNT(*) INTO existe_copia FROM copies WHERE SIGNATURE = p_signature;
    IF existe_copia = 0 THEN
        RAISE_APPLICATION_ERROR(-20005, 'La copia especificada no existe.');
    END IF;

    -- Verificar si el usuario tiene una reserva activa para hoy
    SELECT COUNT(*) INTO tiene_reserva
    FROM loans
    WHERE USER_ID = p_user_id
      AND SIGNATURE = p_signature
      AND STOPDATE = TRUNC(SYSDATE)
      AND TYPE = 'R';

    IF tiene_reserva > 0 THEN
       -- Convertir la reserva a préstamo correctamente (tipo 'L')
       UPDATE loans
       SET TYPE = 'L',
           TIME = TO_NUMBER(TO_CHAR(SYSDATE,'HH24'))*60 + TO_NUMBER(TO_CHAR(SYSDATE,'MI'))
       WHERE SIGNATURE = p_signature
         AND USER_ID = p_user_id
         AND STOPDATE = TRUNC(SYSDATE)
         AND TYPE = 'R';
       
       DBMS_OUTPUT.PUT_LINE('Reserva convertida en préstamo correctamente.');
       RETURN; 
    END IF; 

    -- Verificar si el usuario ha alcanzado el límite máximo de préstamos/reservas (asumido 5)
    SELECT COUNT(*) INTO num_prestamos
    FROM loans
    WHERE USER_ID = p_user_id AND RETURN IS NULL;
    IF num_prestamos >= 5 THEN
        RAISE_APPLICATION_ERROR(-20002, 'El usuario ha alcanzado el límite máximo de préstamos y reservas.');
    END IF;

    -- Verificar si el usuario está sancionado actualmente
    SELECT COUNT(*) INTO sancionado
    FROM users
    WHERE USER_ID = p_user_id AND BAN_UP2 >= TRUNC(SYSDATE);
    IF sancionado > 0 THEN 
        RAISE_APPLICATION_ERROR(-20003, 'El usuario está sancionado actualmente.');
    END IF;

    -- Verificar disponibilidad inmediata de la copia (no prestada actualmente)
    SELECT COUNT(*) INTO disponible
    FROM loans
    WHERE SIGNATURE = p_signature AND RETURN IS NULL;
    IF disponible > 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'La copia actualmente está prestada.');
    END IF;

    -- Insertar correctamente el préstamo (tipo 'L')
    INSERT INTO loans (SIGNATURE, USER_ID, STOPDATE, TOWN, PROVINCE, TYPE, TIME, RETURN)
    SELECT c.SIGNATURE, p_user_id, TRUNC(SYSDATE), u.TOWN, u.PROVINCE, 'L',0, NULL
    FROM copies c
    JOIN users u ON u.USER_ID = p_user_id
    WHERE c.SIGNATURE = p_signature;

    DBMS_OUTPUT.PUT_LINE('Préstamo creado con éxito.');

END Insertar_Prestamo;
/

BEGIN
    Insertar_Reserva('111', TO_DATE('2022-02-01', 'YYYY-MM-DD'));
END;


BEGIN
    Insertar_Prestamo('FSDB158', 'C012');
END;
