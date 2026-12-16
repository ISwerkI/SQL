--SQLQuery0 - CHECK Procedures.sql
SET DATEFIRST 1;
USE P_418_Import;

--DELETE FROM Schedule;

EXEC sp_InsertSchedule N'P_418', N'Процедурное%C++', N'Олег', N'2025-03-03'
EXEC sp_InsertSchedule N'P_418', N'Объектно%C++', N'Олег', N'2022-05-23'
EXEC sp_InsertSchedule N'P_418', N'%UML%', N'Олег', N'2025-08-01'
--EXEC sp_SelectScheduleFor N'P_418'
EXEC sp_SelectSchedule

SELECT COUNT(*) FROM Schedule;