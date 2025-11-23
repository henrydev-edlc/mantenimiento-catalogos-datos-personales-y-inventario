SELECT * FROM caficion;
SELECT * FROM capellido;
SELECT * FROM ccalle;
SELECT * FROM ccapacidad;
SELECT * FROM cciudad;
SELECT * FROM ccolonia;
SELECT * FROM cdepto;
SELECT * FROM cdeptoproduct;
SELECT * FROM cfrmpago;
SELECT * FROM cgenero;
SELECT * FROM cmarca;
SELECT * FROM cmunicipio;
SELECT * FROM cnombre;
SELECT * FROM cperpag;
SELECT * FROM cpresentproduct;
SELECT * FROM cpuesto;
SELECT * FROM csize;
SELECT * FROM cstatus;
SELECT * FROM ctipoproduct;
SELECT * FROM ctperson;
SELECT * FROM ctpvta;
SELECT * FROM cCatCatal;
SELECT * FROM mdtperson;
SELECT * FROM mdireccion;





CREATE TABLE cCatCatal (
    CvCatCat SERIAL PRIMARY KEY,  -- Clave primaria única de cada catálogo
    DsCatCat VARCHAR(50) NOT NULL,  -- Descripción del catálogo
    NmFisicCat VARCHAR(20) NOT NULL,  -- Nombre físico del catálogo
    NomPriKey VARCHAR(20) NOT NULL,  -- Nombre lógico de la clave primaria
    DesPriKey VARCHAR(20) NOT NULL   -- Nombre lógico de la clave descripción
);











INSERT INTO cCatCatal (DsCatCat, NmFisicCat, NomPriKey, DesPriKey)
VALUES
    ('Aficion de la Persona', 'caficion', 'cvaficion', 'dsaficion'),
    ('Apellidos de Personas', 'capellido', 'cvapellido', 'dsapellido'),
    ('Calle', 'ccalle', 'cvcalle', 'dscalle'),
    ('Capacidad', 'ccapacidad', 'cvcapacidad', 'dscapacidad'),
    ('Ciudad', 'cciudad', 'cvciudad', 'dsciudad'),
    ('Colonia', 'ccolonia', 'cvcolonia', 'dscolonia'),
    ('Departamento', 'cdepto', 'cvdepto', 'dsdepto'),
    ('Departamento de Producto', 'cdeptoproduct', 'cvdeptoproduct', 'dsdeptoproduct'),
    ('Forma de Pago', 'cfrmpago', 'cvfrmpago', 'dsfrmpago'),
    ('Genero', 'cgenero', 'cvgenero', 'dsgenero'),
    ('Marca', 'cmarca', 'cvmarca', 'dsmarca'),
    ('Municipio', 'cmunicipio', 'cvmunicipio', 'dsmunicipio'),
    ('Nombre de Personas', 'cnombre', 'cvnombre', 'dsnombre'),
    ('Permiso de Pago', 'cperpag', 'cvperpag', 'dsperpag'),
    ('Presente Producto', 'cpresentproduct', 'cvpresentproduct', 'dspresentproduct'),
    ('Puesto', 'cpuesto', 'cvpuesto', 'dspuesto'),
    ('Tamanio de Articulos', 'csize', 'cvsize', 'dssize'),
    ('Estatus', 'cstatus', 'cvstatus', 'dsstatus'),
    ('Tipo de Producto', 'ctipoprodct', 'cvtipoproduct', 'dstipoproduct'),
    ('Tipo de Persona', 'ctpperson', 'cvtipperso', 'dstipperso'),
    ('Tipo de Venta', 'ctpvta', 'cvtpvta', 'dstpvta');



	SELECT *FROM ccatcatal where 