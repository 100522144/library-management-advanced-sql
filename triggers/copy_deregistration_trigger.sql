--------------------------------------------------
            --DISPARADOR COPIES--
--------------------------------------------------

CREATE OR REPLACE TRIGGER baja_copia
BEFORE UPDATE ON copies
FOR EACH ROW
WHEN (NEW.CONDITION = 'D')
BEGIN
    :NEW.DEREGISTERED := SYSDATE;
END;
/







