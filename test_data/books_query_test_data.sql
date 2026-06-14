 --PRIMERA PRUEBA


-- Insertar libros
INSERT ALL
    INTO books (TITLE, AUTHOR, COUNTRY, LANGUAGE, PUB_DATE) VALUES ('Libro A', 'Autor 1', 'España', 'Español', 2020)
    INTO books (TITLE, AUTHOR, COUNTRY, LANGUAGE, PUB_DATE) VALUES ('Libro B', 'Autor 2', 'Francia', 'Francés', 2018)
    INTO books (TITLE, AUTHOR, COUNTRY, LANGUAGE, PUB_DATE) VALUES ('Libro C', 'Autor 3', 'EE.UU.', 'Inglés', 2022)
    INTO books (TITLE, AUTHOR, COUNTRY, LANGUAGE, PUB_DATE) VALUES ('Libro D', 'Autor 4', 'Alemania', 'Alemán', 2015)
    INTO books (TITLE, AUTHOR, COUNTRY, LANGUAGE, PUB_DATE) VALUES ('Libro E', 'Autor 5', 'Italia', 'Italiano', 2019)
SELECT * FROM dual;

-- Insertar ediciones en al menos 3 idiomas distintos para 4 libros
INSERT ALL
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('111', 'Libro A', 'Autor 1', 'Español', 'LIB-A1')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('112', 'Libro A', 'Autor 1', 'Inglés', 'LIB-A2')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('113', 'Libro A', 'Autor 1', 'Francés', 'LIB-A3')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('121', 'Libro B', 'Autor 2', 'Francés', 'LIB-B1')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('122', 'Libro B', 'Autor 2', 'Inglés', 'LIB-B2')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('123', 'Libro B', 'Autor 2', 'Alemán', 'LIB-B3')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('131', 'Libro C', 'Autor 3', 'Inglés', 'LIB-C1')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('132', 'Libro C', 'Autor 3', 'Español', 'LIB-C2')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('133', 'Libro C', 'Autor 3', 'Italiano', 'LIB-C3')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('141', 'Libro D', 'Autor 4', 'Alemán', 'LIB-D1')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('142', 'Libro D', 'Autor 4', 'Francés', 'LIB-D2')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('143', 'Libro D', 'Autor 4', 'Portugués', 'LIB-D3')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('151', 'Libro E', 'Autor 5', 'Italiano', 'LIB-E1')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('152', 'Libro E', 'Autor 5', 'Inglés', 'LIB-E2')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('153', 'Libro E', 'Autor 5', 'Francés', 'LIB-E3')
SELECT * FROM dual;

-- Insertar copias
INSERT ALL
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C001', '111', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C002', '112', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C003', '113', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C004', '121', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C005', '122', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C006', '123', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C007', '131', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C008', '132', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C009', '133', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C010', '141', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C011', '142', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C012', '143', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C013', '151', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C014', '152', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C015', '153', 'G')
SELECT * FROM dual;

-- Insertar todos los datos nenecarios para poder registrar un préstamo
    --Routes
INSERT INTO routes (ROUTE_ID) 
VALUES ('R001');

    --Drivers
INSERT INTO drivers (PASSPORT, EMAIL, FULLNAME, BIRTHDATE, PHONE, ADDRESS, CONT_START, CONT_END) 
VALUES ('A123456789', 'driver@email.com', 'Carlos Pérez', TO_DATE('1980-05-15', 'YYYY-MM-DD'), 612345678, 'Calle Ejemplo 456', TO_DATE('2020-01-01', 'YYYY-MM-DD'), NULL);
   
    --Assign driver
INSERT INTO assign_drv (PASSPORT, TASKDATE, ROUTE_ID) 
VALUES ('A123456789', TO_DATE('2025-03-29', 'YYYY-MM-DD'), 'R001');

    --Bibus
INSERT INTO bibuses (PLATE, LAST_ITV, NEXT_ITV) 
VALUES ('B1234567', TO_DATE('2025-03-01', 'YYYY-MM-DD'), TO_DATE('2025-09-01', 'YYYY-MM-DD'));

    --Assign bus
INSERT INTO assign_bus (PLATE, TASKDATE, ROUTE_ID) 
VALUES ('B1234567', TO_DATE('2025-03-29', 'YYYY-MM-DD'), 'R001');


    --Municipalities
INSERT INTO municipalities (TOWN, PROVINCE, POPULATION) 
VALUES ('Madrid', 'Madrid', 3200);

    --Users
INSERT INTO users (USER_ID, ID_CARD, NAME, SURNAME1, SURNAME2, BIRTHDATE, TOWN, PROVINCE, ADDRESS, EMAIL, PHONE, TYPE, BAN_UP2) 
VALUES ('U001', '12345678901234567', 'Juan', 'Pérez', 'García', TO_DATE('1990-01-01', 'YYYY-MM-DD'), 'Madrid', 'Madrid', 'Calle123', 'juan.perez@email.com', 612345678, 'A', NULL);

    --Stops 
INSERT INTO stops (TOWN, PROVINCE, ADDRESS, ROUTE_ID, STOPTIME) 
VALUES ('Madrid', 'Madrid', 'Calle de Ejemplo, 123', 'R001', 120);

    --Services
INSERT INTO services (TOWN, PROVINCE, BUS, TASKDATE, PASSPORT) 
VALUES ('Madrid', 'Madrid', 'B1234567', TO_DATE('2025-03-29', 'YYYY-MM-DD'), 'A123456789');

    --Insertar el prréstamo
INSERT INTO loans (SIGNATURE, USER_ID, STOPDATE, TOWN, PROVINCE, TYPE, TIME) 
VALUES ('C013', 'U001', TO_DATE('2025-03-29', 'YYYY-MM-DD'), 'Madrid', 'Madrid', 'L', 10);














--SEGUNDA PRUEBA
--------------
--Insertar libros
INSERT ALL
    INTO books (TITLE, AUTHOR, COUNTRY, LANGUAGE, PUB_DATE) VALUES ('Libro A', 'Autor 1', 'España', 'Español', 2020)
    INTO books (TITLE, AUTHOR, COUNTRY, LANGUAGE, PUB_DATE) VALUES ('Libro B', 'Autor 2', 'Francia', 'Francés', 2018)
    INTO books (TITLE, AUTHOR, COUNTRY, LANGUAGE, PUB_DATE) VALUES ('Libro C', 'Autor 3', 'EE.UU.', 'Inglés', 2022)
    INTO books (TITLE, AUTHOR, COUNTRY, LANGUAGE, PUB_DATE) VALUES ('Libro D', 'Autor 4', 'Alemania', 'Alemán', 2015)
    INTO books (TITLE, AUTHOR, COUNTRY, LANGUAGE, PUB_DATE) VALUES ('Libro E', 'Autor 5', 'Italia', 'Italiano', 2019)
SELECT * FROM dual;

-- Insertar ediciones en al menos 3 idiomas distintos para 4 libros
INSERT ALL
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('111', 'Libro A', 'Autor 1', 'Español', 'LIB-A1')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('112', 'Libro A', 'Autor 1', 'Español', 'LIB-A2')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('113', 'Libro A', 'Autor 1', 'Francés', 'LIB-A3')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('121', 'Libro B', 'Autor 2', 'Francés', 'LIB-B1')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('122', 'Libro B', 'Autor 2', 'Inglés', 'LIB-B2')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('123', 'Libro B', 'Autor 2', 'Alemán', 'LIB-B3')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('131', 'Libro C', 'Autor 3', 'Inglés', 'LIB-C1')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('132', 'Libro C', 'Autor 3', 'Español', 'LIB-C2')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('133', 'Libro C', 'Autor 3', 'Italiano', 'LIB-C3')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('141', 'Libro D', 'Autor 4', 'Alemán', 'LIB-D1')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('142', 'Libro D', 'Autor 4', 'Francés', 'LIB-D2')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('143', 'Libro D', 'Autor 4', 'Portugués', 'LIB-D3')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('151', 'Libro E', 'Autor 5', 'Italiano', 'LIB-E1')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('152', 'Libro E', 'Autor 5', 'Inglés', 'LIB-E2')
    INTO editions (ISBN, TITLE, AUTHOR, LANGUAGE, NATIONAL_LIB_ID) VALUES ('153', 'Libro E', 'Autor 5', 'Francés', 'LIB-E3')
SELECT * FROM dual;

-- Insertar copias
INSERT ALL
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C001', '111', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C002', '112', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C003', '113', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C004', '121', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C005', '122', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C006', '123', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C007', '131', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C008', '132', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C009', '133', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C010', '141', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C011', '142', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C012', '143', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C013', '151', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C014', '152', 'G')
    INTO copies (SIGNATURE, ISBN, CONDITION) VALUES ('C015', '153', 'G')
SELECT * FROM dual;

-- Insertar todos los datos nenecarios para poder registrar un préstamo
    --Routes
INSERT INTO routes (ROUTE_ID) 
VALUES ('R001');

    --Drivers
INSERT INTO drivers (PASSPORT, EMAIL, FULLNAME, BIRTHDATE, PHONE, ADDRESS, CONT_START, CONT_END) 
VALUES ('A123456789', 'driver@email.com', 'Carlos Pérez', TO_DATE('1980-05-15', 'YYYY-MM-DD'), 612345678, 'Calle Ejemplo 456', TO_DATE('2020-01-01', 'YYYY-MM-DD'), NULL);
   
    --Assign driver
INSERT INTO assign_drv (PASSPORT, TASKDATE, ROUTE_ID) 
VALUES ('A123456789', TO_DATE('2025-03-29', 'YYYY-MM-DD'), 'R001');

    --Bibus
INSERT INTO bibuses (PLATE, LAST_ITV, NEXT_ITV) 
VALUES ('B1234567', TO_DATE('2025-03-01', 'YYYY-MM-DD'), TO_DATE('2025-09-01', 'YYYY-MM-DD'));

    --Assign bus
INSERT INTO assign_bus (PLATE, TASKDATE, ROUTE_ID) 
VALUES ('B1234567', TO_DATE('2025-03-29', 'YYYY-MM-DD'), 'R001');


    --Municipalities
INSERT INTO municipalities (TOWN, PROVINCE, POPULATION) 
VALUES ('Madrid', 'Madrid', 3200);

    --Users
INSERT INTO users (USER_ID, ID_CARD, NAME, SURNAME1, SURNAME2, BIRTHDATE, TOWN, PROVINCE, ADDRESS, EMAIL, PHONE, TYPE, BAN_UP2) 
VALUES ('U001', '12345678901234567', 'Juan', 'Pérez', 'García', TO_DATE('1990-01-01', 'YYYY-MM-DD'), 'Madrid', 'Madrid', 'Calle123', 'juan.perez@email.com', 612345678, 'A', NULL);

    --Stops 
INSERT INTO stops (TOWN, PROVINCE, ADDRESS, ROUTE_ID, STOPTIME) 
VALUES ('Madrid', 'Madrid', 'Calle de Ejemplo, 123', 'R001', 120);

    --Services
INSERT INTO services (TOWN, PROVINCE, BUS, TASKDATE, PASSPORT) 
VALUES ('Madrid', 'Madrid', 'B1234567', TO_DATE('2025-03-29', 'YYYY-MM-DD'), 'A123456789');

    --Insertar el prréstamo
--INSERT INTO loans (SIGNATURE, USER_ID, STOPDATE, TOWN, PROVINCE, TYPE, TIME) 
--VALUES ('C013', 'U001', TO_DATE('2025-03-29', 'YYYY-MM-DD'), 'Madrid', 'Madrid', 'L', 10);













