--SQLQuery2 - SELECT.sql
USE P_418_IMPORT;

--SELECT 
--		group_id		AS		N'ID',
--		group_name		AS		N'Группа',	
--		direction_name	AS		N'Направление обучения'
--FROM	Groups, Directions 
--WHERE	direction = direction_id;

SELECT 
last_name + ' ' + first_name + ' ' + middle_name				AS	N'Студент', 
birth_date														AS	N'Дата рождения',
CONVERT(INT, DATEDIFF(HOUR,birth_date, GETDATE())/(365.25*24))	AS	N'Возраст',
group_name														AS	N'Группа', 
direction_name													AS	N'Направление обучения',
COUNT(*) OVER()													AS N'Количество студентов'
FROM Students, Directions, Groups
WHERE  direction = direction_id 
AND [group] = group_id 
AND CONVERT(INT, DATEDIFF(HOUR,birth_date, GETDATE())/(365.25*24)) BETWEEN 30 AND 40 --От 30 до 40 лет
ORDER BY birth_date DESC
SELECT COUNT(*) AS N'Общее количество студентов'		--Количество студентов
FROM Students
;