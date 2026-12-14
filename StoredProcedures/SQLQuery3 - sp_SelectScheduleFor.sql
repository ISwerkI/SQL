--SQLQuery3 - sp_SelectScheduleFor.sql
SET DATEFIRST 1;
USE P_418_Import;
GO

ALTER PROCEDURE sp_SelectScheduleFor
	@group_name AS NVARCHAR(10)
AS
BEGIN
	SELECT 
			[Группа]				=	group_name,
			[Название дисциплины]	=	discipline_name,
			[Дата]					=	[date],
			[Время]					=	[time]
	FROM Schedule,Groups, Disciplines
	WHERE @group_name = group_name
	AND		[group]	= group_id
	AND		discipline = discipline_id

END
			
