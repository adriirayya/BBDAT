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
		CONSTRAINT fk_articulo_pub FOREIGN KEY (codigoPub) REFERENCES PUB(codigo)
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









