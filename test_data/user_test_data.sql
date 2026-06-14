-- Insertar datos en la tabla municipalities
INSERT INTO municipalities (town, province, population) VALUES ('Madrid', 'Madrid', 320);  


INSERT INTO users (
    user_id, 
    id_card, 
    name, 
    surname1, 
    surname2, 
    birthdate, 
    town, 
    province, 
    address, 
    email, 
    phone, 
    type, 
    ban_up2
) 
VALUES (
    'FSDB158', 
    '12345678901234567',  
    'Nombre de Prueba', 
    'Apellido1', 
    'Apellido2', 
    TO_DATE('2000-01-01', 'YYYY-MM-DD'), 
    'Madrid', 
    'Madrid', 
    'Calle de Ejemplo 123', 
    'user@example.com', 
    123456789,  
    'A',
    NULL  
);

