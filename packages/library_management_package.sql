-----------------------------------------------------------------------
                           --Package--                                                                                    
------------------------------------------------------------------------

CREATE OR REPLACE PACKAGE Foundicu AS
  PROCEDURE Insertar_Prestamo(p_user_id VARCHAR2, p_signature CHAR);
  PROCEDURE Insertar_Reserva(p_isbn VARCHAR2, p_fecha DATE);
  PROCEDURE Registrar_Devolucion(p_signature CHAR);
END Foundicu;
/


CREATE OR REPLACE PACKAGE BODY Foundicu AS

  PROCEDURE Insertar_Prestamo(p_user_id VARCHAR2, p_signature CHAR) IS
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
           TIME = 0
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
    SELECT c.SIGNATURE, p_user_id, TRUNC(SYSDATE), u.TOWN, u.PROVINCE, 'L', 0, NULL
    FROM copies c
    JOIN users u ON u.USER_ID = p_user_id
    WHERE c.SIGNATURE = p_signature;

    DBMS_OUTPUT.PUT_LINE('Préstamo creado con éxito.');
  END Insertar_Prestamo;

  PROCEDURE Insertar_Reserva(p_isbn VARCHAR2, p_fecha DATE) IS
    usuario             users.user_id%TYPE := USER;
    num_prest_reserv    NUMBER;
    sancionado          NUMBER;
    copia_disponible    copies.signature%TYPE;
  BEGIN

    -- 1. Verificar que el usuario exista
    SELECT COUNT(*) INTO sancionado
    FROM users
    WHERE user_id = usuario;

    IF sancionado = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'El usuario no existe');
    END IF;

    -- 2. Comprobar si ha alcanzado el límite de 5 préstamos o reservas activas
    SELECT COUNT(*) INTO num_prest_reserv
    FROM loans
    WHERE user_id = usuario AND return IS NULL;

    IF num_prest_reserv >= 5 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Has alcanzado el límite de préstamos/reservas activos');
    END IF;

    -- 3. Verificar si está sancionado
    SELECT COUNT(*) INTO sancionado
    FROM users
    WHERE user_id = usuario AND BAN_UP2 >= SYSDATE;

    IF sancionado > 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'No puedes reservar, estás sancionado');
    END IF;

    -- 4. Buscar una copia disponible de ese ISBN
    SELECT signature INTO copia_disponible
    FROM copies c
    WHERE c.isbn = p_isbn
    AND NOT EXISTS (
        SELECT 1 FROM loans l
        WHERE l.signature = c.signature AND l.return IS NULL
    );

    -- 5. Insertar la reserva en la tabla loans
    INSERT INTO loans (signature, user_id, stopdate, town, province, type, time, return) 
    VALUES (
        copia_disponible,
        usuario,
        p_fecha,
        (SELECT town FROM users WHERE user_id = usuario),
        (SELECT province FROM users WHERE user_id = usuario),
        'R',
        0,
        NULL
    );

    DBMS_OUTPUT.PUT_LINE('Reserva realizada con éxito.');
  END Insertar_Reserva;

  PROCEDURE Registrar_Devolucion(p_signature CHAR) IS
    v_user_id         users.user_id%TYPE := USER;
    v_stopdate        DATE;
    v_dias_prestamo   NUMBER;
    v_existe          NUMBER;
  BEGIN
    -- Comprobar que exista un préstamo 
    SELECT COUNT(*) INTO v_existe
    FROM loans
    WHERE SIGNATURE = p_signature AND RETURN IS NULL;
    
    -- Si no existe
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
  END Registrar_Devolucion;

END Foundicu;
/


