
CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE Team (
	id_team  VARCHAR(10) PRIMARY KEY,
	name_team VARCHAR(10) NOT NULL,
    country_team VARCHAR(10) NOT NULL,
    boss_team VARCHAR(10) NOT NULL,
    date_team DATE
);

CREATE TABLE Player (
	id_player VARCHAR(10) PRIMARY KEY,
	fullname_player VARCHAR(50) NOT NULL,
    nickname_player VARCHAR(10) NOT NULL,
    position_player VARCHAR(10) NOT NULL,
    salary_player DECIMAL(10,2)  NOT NULL CHECK (salary_player >= 0),
    id_team VARCHAR(10),
    FOREIGN KEY (id_team) REFERENCES Team(id_team)
);

CREATE TABLE Matchs (
	id_match  VARCHAR(10) PRIMARY KEY,
    starttime_match DATETIME DEFAULT current_timestamp,
    result_match VARCHAR(20)
);

CREATE TABLE Match_Statistic (
	id_player VARCHAR(10),
    id_match VARCHAR(10),
    kills_player DECIMAL(10,0)  NOT NULL,
    deaths_player DECIMAL(10,0)  NOT NULL,
    assists_player DECIMAL(10,0)  NOT NULL,
    FOREIGN KEY (id_player) REFERENCES Player(id_player),
    FOREIGN KEY (id_match) REFERENCES Matchs(id_match)
);

ALTER TABLE Matchs
ADD COLUMN GIAITHUONG TEXT;

ALTER TABLE Team
RENAME COLUMN country_team TO KHUVUC;

-- DROP TABLE Matchs;
-- DROP TABLE Match_Statistic ;

INSERT Team 
VALUES ('T001','GENG','KOREAN','Danial','2024-4-29'),
('T002','T1','KOREAN','Gun','2024-4-24'),
('T003','AL','Vietnam','QUAN','2024-3-22'),
('T004','BLG','CHINA','DIEPTHU','2024-5-23'),
('T005','RX','AMERICA','NEYMAR','2024-1-1');

INSERT Player 
VALUES ('P001','Yoohan','GODDOG','top laner','29000000','T001'),
('P002','NHAT DIEP CHI THU','QUAN MAC TEU','mid laner',70000000,'T003'),
('P003','HUA THANH','TIEU HAI TU','Jungler',70000000,'T004'),
('P004','TRAN NHI NGUU','DOGMAD','Jungler',80000000,'T004'),
('P005','HUA THAT AN','anl','top laner',69000000,'T005');

INSERT INTO Matchs 
 VALUES ('MS_001', '2026-05-01 18:00:00', '2-0'),
('MS_007', '2026-05-02 20:00:00', '1-2'),
('MS_003', '2026-05-03 15:00:00', '2-1'),
('MS_004', '2026-05-04 19:00:00', '0-2'),
('MS_005', '2026-05-05 17:00:00', '2-0');

INSERT INTO Match_Statistic VALUES 
('MS_001', 'P001', 5, 1, 10),
('MS_007', 'P002', 8, 2, 5),
('MS_007', 'P004', 3, 4, 7),
('MS_003', 'P003', 12, 0, 8),
('MS_005', 'P005', 4, 2, 12);

SET SQL_SAFE_UPDATES = 0;
UPDATE Player
SET salary_player = salary_player +(salary_player*0.2)
WHERE position_player = 'Jungler';

DELETE FROM Team 
WHERE boss_team IS NULL;

SELECT*
FROM Player
WHERE salary_player BETWEEN 50000000 AND 150000000;

SELECT*
FROM Matchs
WHERE id_match = 'MS_007';

SELECT KHUVUC AS 'Khu Vuc',nickname_player as 'Biet danh',position_player as 'Vi tri'
FROM Team as t, Player as p
WHERE t.id_team = p.id_team AND t.KHUVUC = 'Vietnam';



