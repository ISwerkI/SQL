--SQLQuery0 - CHECK Procedures.sql
USE P_418_Import;
--DELETE FROM Schedule;
--EXEC sp_InsertSchedule N'PU_211', N'Процедурное%C++', N'Олег', N'2022-09-05'
--EXEC sp_InsertSchedule N'P_418', N'Процедурное%C++', N'Олег', N'2025-05-23'
--EXEC sp_SelectSchedule
EXEC sp_SelectScheduleFor N'P_418'

SELECT COUNT(*) FROM Schedule;