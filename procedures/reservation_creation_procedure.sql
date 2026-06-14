-----------------------------------------------------------------------
                --PROCEDIMIENTO INSERTAR RESERVA--
-----------------------------------------------------------------------

CREATE OR REPLACE PROCEDURE Insertar_Reserva (
    p_isbn  VARCHAR2,
    p_fecha DATE
) AS
    usuario             users.user_id%TYPE := USER;
    num_prest_reserv    NUMBER;
    sancionado          NUMBER;
    copia_disponible     copies.signature%TYPE;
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

END;
/
