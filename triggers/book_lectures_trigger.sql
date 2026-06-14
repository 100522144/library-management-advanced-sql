--------------------------------------------------
            --DISPARADOR LECTURAS--
--------------------------------------------------

CREATE OR REPLACE TRIGGER numero_lecturas
AFTER INSERT ON loans
FOR EACH ROW
BEGIN
    UPDATE books
    SET LECTURES = LECTURES + 1
    WHERE (TITLE, AUTHOR) = (
        SELECT e.TITLE, e.AUTHOR
        FROM editions e
        JOIN copies c ON e.ISBN = c.ISBN
        WHERE c.SIGNATURE = :NEW.SIGNATURE
    );
END;
/
