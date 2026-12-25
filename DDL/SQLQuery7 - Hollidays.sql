--SQLQuery7 - Hollidays.sql
USE P_418_Import;
DROP TABLE DaysOFF;
DROP TABLE Holidays;
CREATE TABLE Holidays
(
	holiday_id		TINYINT			PRIMARY KEY,
	holiday_name	NVARCHAR(50)	NOT NULL,
	duration		TINYINT			NOT NULL,
	[month]			TINYINT			NULL,
	[day]			TINYINT			NULL,

);

CREATE TABLE DaysOFF
(
	[date]		DATE,
	holiday		TINYINT
	CONSTRAINT FK_Holidays FOREIGN KEY	REFERENCES Holidays(holiday_id),
	PRIMARY KEY([date], holiday)
);

INSERT Holidays
			(holiday_id,holiday_name,duration ,[month], [day])
VALUES
			(1,		N'Новогодние праздники',	14,		NULL, NULL),
			(2,		N'23 февраля',				3,		2,		23),
			(3,		N'8 марта',					3,		3,		8),
			(4,		N'Пасха',					3,		NULL,	NULL),
			(5,		N'Майские праздники',		10,		5,		1),
			(6,		N'Летние канникулы',		14,		NULL,	NULL);