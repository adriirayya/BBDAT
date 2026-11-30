--EJERCICIOS TABLAS
create database Pruebas;
--EJ1
CREATE TABLE Pais (
idPais INT, 
nombrePais NVARCHAR NOT NULL,
CONSTRAINT pk_pais PRIMARY KEY(idPais)
);
--EJ2
CREATE TABLE Region (
idRegion INT,
nombreRegion NVARCHAR(300),
hemisferioRegion NVARCHAR(50),
CONSTRAINT pk_region PRIMARY KEY (idRegion),
CONSTRAINT ch_hemisferio_region CHECK (hemisferioRegion IN ('NORTE' ,'SUR'))

);
--EJ3
ALTER TABLE Pais 
ADD idRegion INT
ALTER TABLE Pais
ADD CONSTRAINT fk_region_pais FOREIGN KEY (idRegion) REFERENCES Pais(idPais)


--EJ4
ALTER TABLE Pais 
ADD CONSTRAINT ch_pais CHECK (nombrePais IN('Italia','India','China'))
--EJ5
CREATE TABLE Trabajo (
idTrabajo NVARCHAR(10),
nombreTrabajo NVARCHAR(35) NOT NULL,
salarioMin DECIMAL(8,2),
salarioMax DECIMAL(8,2),
CONSTRAINT pk_trabajo PRIMARY KEY(idTrabajo),
CONSTRAINT ch_trabajo_min CHECK (salarioMin <= 25000)
);
--EJ6
CREATE TABLE Trabajador (
idTrabajador NVARCHAR(9),
nombreTrabajador NVARCHAR(200) NOT NULL,
apellido1Trabajador NVARCHAR(200) NOT NULL,
apellido2Trabajador NVARCHAR(200) NOT NULL,
fechaNacTrabajador DATE NOT NULL,
CONSTRAINT pk_trabajador PRIMARY KEY(idTrabajador)
);
--EJ7
CREATE TABLE Historial_Trabajo (
	idTrabajador NVARCHAR(9),
	idTrabajo NVARCHAR(10),
	fecha_comienzo DATE NOT NULL,
	fecha_finalizacion DATE NOT NULL,
	CONSTRAINT pk_historial_trabajo PRIMARY KEY (idTrabajador, idTrabajo),
	CONSTRAINT fk_hisroial_trabajador FOREIGN KEY (idTrabajador ) REFERENCES Trabajador(idTrabajador),
	CONSTRAINT fk_historial_trabajo FOREIGN KEY (idTrabajo ) REFERENCES Trabajo(idTrabajo)
  
	ON UPDATE CASCADE
	ON DELETE CASCADE
  );
--EJ8
ALTER TABLE Pais
ADD CONSTRAINT UQ_Pais UNIQUE (idPais)
--EJ9
ALTER TABLE Trabajo
ADD CONSTRAINT DF_Trabajo_SalarioMinimo
DEFAULT 1500 FOR salario_minimo;

--EJERCICIOS USUARIO





--EJERCICIOS PARA ENTREGAR
--EJ1
CREATE DATABASE Pubs;
CREATE TABLE PUB (
	codigo NVARCHAR(50) not null,
	nombre NVARCHAR(30) not null,
	licenciaFiscal  NVARCHAR(50) not null,
	domicilio NVARCHAR(50), 
	fechaApertura DATE not null,
	horario TIME not null,
	codigoLocalidad INT not null,
	CONSTRAINT pk_pub_codigo PRIMARY KEY (codigo),
	CONSTRAINT ch_pub_horario CHECK (horario IN ('HORARIO1','HORARIO2','HORARIO3')),
	);

	CREATE TABLE Empleado (
	DNIempleado NVARCHAR(9) not null,
	nombre NVARCHAR(30) not null,
	domicilio NVARCHAR(50),
	CONSTRAINT pk_empleado_DNIempleado PRIMARY KEY (DNIempleado)
	);

	CREATE TABLE Titular (
	DNItitular NVARCHAR(9) not null,
	nombre NVARCHAR(30) not null,
	domicilio NVARCHAR(50),
	codigoPub NVARCHAR(50) not null,
	CONSTRAINT pk_titular_DNItitular PRIMARY KEY(DNItitular),
	CONSTRAINT fk_titular_pub FOREIGN KEY (codigoPub) REFERENCES PUB(codigo)
	);

	CREATE TABLE Articulo (
	codigoArticulo NVARCHAR(50) not null,
	nombre NVARCHAR(30) not null,
	cantidad NUMERIC(5,2) not null,
	precio NUMERIC(5,2) not null,
	codigoPub NVARCHAR(50) not null,
	CONSTRAINT pk_articulo_codigoArticulo PRIMARY KEY(codigoArticulo),
		CONSTRAINT fk_articulo_pub FOREIGN KEY (codigoPub) REFERENCES PUB(codigo),
		CONSTRAINT ch_articulo_precio CHECK (precio > 0)
);

CREATE TABLE Localidad (
codigoLocalidad NVARCHAR(50) not null,
nombre NVARCHAR(30) not null,
CONSTRAINT pk_localidad_codigoLocalidad PRIMARY KEY(codigoLocalidad),
);

CREATE TABLE Pub_empleado (
codigoPub NVARCHAR(50) not null,
DNIempleado NVARCHAR(9) not null,
funcion NVARCHAR(50) not null,
CONSTRAINT pk_pub_codigos PRIMARY KEY (codigoPub,DNIempleado,funcion),
CONSTRAINT ch_pub_funcion CHECK(funcion IN ('CAMARERO','SEGURIDAD','LIMPIEZA'))
);

--Apartado1
CREATE LOGIN adminPubs
WITH PASSWORD = 'NoSeQuEpOnEr67!';

CREATE USER administradorPubs 
FOR LOGIN adminPubs;

--Apartado2
CREATE USER lectorDatos WITHOUT LOGIN;
--Apartado3
GRANT SELECT
ON Localidad
TO lectorDatos;

GRANT SELECT
ON PUB
TO lectorDatos;

GRANT SELECT
ON Articulo
TO lectorDatos;

--Apartado4
CREATE LOGIN gestarArticulos 
WITH PASSWORD = '67papoi!';

CREATE USER gestorArticulos
FOR LOGIN gestarArticulos;

GRANT SELECT, INSERT, UPDATE
ON Empleado
TO gestorArticulos;

GRANT SELECT, INSERT, UPDATE
ON Pub_empleado
TO gestorArticulos;

DENY DELETE
ON Articulo
TO gestorArticulos;
--Apartado5
CREATE LOGIN gestarEmpleado
WITH PASSWORD = 'Teoesfera3!';

CREATE USER gestorEmpleado
FOR LOGIN gestarEmpleado;

GRANT INSERT, UPDATE, DELETE
ON Empleado
TO gestorEmpleado;

GRANT INSERT, UPDATE, DELETE
ON Pub_empleado
TO gestorEmpleado;

DENY SELECT
ON Articulo
TO gestorEmpleado;

--Apartado6
GRANT SELECT, INSERT, UPDATE
ON PUB
TO administradorPubs
WITH GRANT OPTION;


--Apartado7
REVOKE UPDATE
ON Articulo
TO gestorArticulos;
--Apartado8
DENY SELECT, INSERT, UPDATE, DELETE
ON Titular
TO lectorDatos;
--Apartado9
ALTER USER gestorEmpleado WITH LOGIN = gestarEmpleadoss;
ALTER USER gestorEmpleado WITH NAME = encargadoPersonal; 

--Apartado10
GRANT SELECT, INSERT, UPDATE, DELETE
ON Titular
TO administradorPubs;
--Apartado11
DROP USER lectorDatos



--EJERCICIO 2
CREATE DATABASE GestionEntradas;
CREATE TABLE Espectaculo (
codEspectaculo NVARCHAR(50) not null,
nomEspectaculo NVARCHAR(30) not null,
tipoEspectaculo NVARCHAR(30) not null,
fechaInicio DATE not null,
fechaFinal DATE not null,
interprete NVARCHAR(30) not null,
codRecinto NVARCHAR(50) not null,
CONSTRAINT pk_espectaculo_codEspectaculo PRIMARY KEY(codEspectaculo),
);

CREATE TABLE Precio_representacion (
codEspectaculo NVARCHAR(50) not null,
codRepresentación NVARCHAR(50) not null,
pvpEspectaculo MONEY not null,
CONSTRAINT pk_precioRepre_codigos PRIMARY KEY (codEspectaculo, codRepresentación),
CONSTRAINT fk_precio_Espectaculo FOREIGN KEY (codEspectaculo) REFERENCES Espectaculo(codEspectaculo)
);

CREATE TABLE Recinto (
codRecinto NVARCHAR(50) not null,
nomRecinto NVARCHAR(30) not null,
dirRecinto NVARCHAR(30) not null,
ciuRecinto NVARCHAR(30) not null,
telRecinto NVARCHAR(12) not null,
horRecinto TIME not null,
CONSTRAINT pk_recinto_codRecinto PRIMARY KEY (codRecinto),
);

CREATE TABLE Asiento (
numAsiento NVARCHAR(30) not null,
filAsiento NVARCHAR(30) not null,
codRecinto NVARCHAR(50) not null,
CONSTRAINT pk_asiento_codigos PRIMARY KEY (numAsiento, filAsiento),
CONSTRAINT fk_asiento_recinto FOREIGN KEY (codRecinto) REFERENCES Recinto(codRecinto)
);

CREATE TABLE Representacion (
codRepresentacion NVARCHAR(50) not null,
codEspectaculo NVARCHAR(50) not null,
fechaRepresentacion DATE not null,
horaRepresentacion TIME not null,
CONSTRAINT pk_representacion_codRepresentacion PRIMARY KEY (codRepresentacion),
CONSTRAINT fk_representacion_espectaculo FOREIGN KEY (codEspectaculo) REFERENCES Espectaculo(codEspectaculo)
);

CREATE TABLE Entrada (
codEntrada NVARCHAR(50) not null,
codRepresentacion NVARCHAR(50) not null,
codRecinto NVARCHAR(50) not null,
numAsiento NVARCHAR(30) not null,
filAsiento NVARCHAR(30) not null,
dniEspectador NVARCHAR(50) not null,
CONSTRAINT pk_entrada_codigos PRIMARY KEY (codEntrada),
CONSTRAINT fk_entrada_representacion FOREIGN KEY (codRepresentacion) REFERENCES Representacion(codRepresentacion),
CONSTRAINT fk_entrada_recinto FOREIGN KEY (codRecinto) REFERENCES Recinto(codRecinto),
CONSTRAINT fk_entrada_asiento FOREIGN KEY (numAsiento,filAsiento) REFERENCES asiento(numAsiento,filAsiento)
);
CREATE TABLE Espectador (
dniEspectador NVARCHAR(9) not null,
nomEspectador NVARCHAR(30) not null,
dirEspectador NVARCHAR(30) not null,
telEspectador NVARCHAR(12) not null,
ciuEspectador NVARCHAR(30) not null,
numerotarjeta NVARCHAR(20) not null,
CONSTRAINT pk_espectador_dniespectador PRIMARY KEY (dniEspectador)
);

--EJ1
CREATE LOGIN adminEntradas
WITH PASSWORD = 'nosEquePoner31!';

CREATE USER adminEntradas
FOR LOGIN adminEntradas;

--EJ2
CREATE USER consultaPublica WITHOUT LOGIN;

--EJ3

GRANT SELECT 
ON Recinto TO
consultaPublica;

GRANT SELECT
ON Espectaculo 
TO consultaPublica;

GRANT SELECT
ON Representacion
TO consultaPublica;

--EJ4
CREATE LOGIN gestorEspectaculos
WITH PASSWORD = 'Constraseña1!XD';

CREATE USER gestorEspectaculos
FOR LOGIN gestorEspectaculos;

GRANT SELECT, INSERT, UPDATE
ON Espectaculo
TO gestorEspectaculos;


--EJ5
CREATE LOGIN gestorRecintos
WITH PASSWORD = 'CONSTRASesña32!';

CREATE USER gestorRecintos
FOR LOGIN gestorRecintos;

GRANT INSERT, UPDATE, DELETE
ON Recinto TO gestorRecintos;



--EJ6
CREATE LOGIN usuarioEspectador
WITH PASSWORD = 'SMRNEekesn12';

CREATE USER usuarioEspectador
FOR LOGIN usuarioEspectador;

GRANT SELECT 
ON Espectaculo
TO usuarioEspectador;

GRANT SELECT 
ON Espectaculo 
TO usuarioEspectador;

GRANT SELECT 
ON Entrada 
TO usuarioEspectador;

--EJ7
GRANT INSERT, UPDATE, DELETE
ON Entrada
TO adminEntradas
WITH GRANT OPTION;

--EJ8
REVOKE UPDATE
ON Espectaculo 
FROM gestorEspectaculos;

--EJ9
DENY SELECT, INSERT, UPDATE, DELETE
ON Espectador
TO consultaPublica;

--EJ10
ALTER USER gestorRecintos
WITH NAME = coordinadorRecintos;

ALTER LOGIN gestorRecintos
WITH NAME = coordinadorRecintos;

--EJ11
GRANT CONTROL
ON Representacion 
TO adminEntradas;

--EJ12
DROP USER consultaPublica;