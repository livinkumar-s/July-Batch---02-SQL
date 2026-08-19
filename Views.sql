USE julybatch2;

SELECT * from students;

INSERT into students (name,mark,dept) VALUES ("Leo",99,"ECE");

CREATE VIEW topRankedStudents AS 
SELECT * from students order by mark desc limit 3;


select * from toprankedstudents;

CREATE VIEW playeriplteam AS SELECT 
name,team from cricketer c INNER JOIN iplteam i ON c.id=i.playerId;
select * from playeriplteam;

DROP VIEW playeriplteam;