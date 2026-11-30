--EJERCICIOS BASE DE DATOS
--EJ1
create database TallerMecanico;

--EJ2
create database TallerMecanico_SucursalA;
--EJ3
drop database TallerMecanico_SucursalA;
--EJ4
create database TallerMecanico_Respaldo;
--EJ5
 ALTER DATABASE TallerMecanico_Respaldo
 MODIFY NAME = TallerMecanico_Backup;

--EJ6
create database TallerMecanico_SucursalB;
--EJ7
drop database TallerMecanico_Backup;
--EJ8
create database TallerMecanico_Almacen;
--EJ9
ALTER DATABASE TallerMecanico_Almacen
 MODIFY NAME = TallerMecanico_Inventario;
--EJ10
drop database TallerMecanico_SucursalB;

