use julybatch2;

CREATE TABLE iplTeam (
id int primary key auto_increment,
team varchar(40) not null,
playerId int not null
);

select * from cricketer;
select * from iplteam;

INSERT INTO iplteam (team,playerId) VALUES 
("RCB",2),
("MI",3),
("CSK",4),
("KKR",10);

SELECT cricketer.name,iplteam.team from cricketer 
INNER JOIN iplteam ON cricketer.id=iplteam.playerId;

SELECT * from cricketer 
LEFT JOIN iplteam ON cricketer.id=iplteam.playerId;

SELECT * from cricketer 
RIGHT JOIN iplteam ON cricketer.id=iplteam.playerId;

SELECT * from cricketer 
LEFT JOIN iplteam ON cricketer.id=iplteam.playerId
UNION
SELECT * from cricketer 
RIGHT JOIN iplteam ON cricketer.id=iplteam.playerId;

select c.name,j.jersey as jerseyNumber,i.team 
from cricketer c inner join jersey j on
c.id=j.playerId inner join iplteam i
on c.id=i.playerId;

select * from actors;


create table industry (
id int primary key auto_increment,
name varchar(20) not null unique
);

create table actorDetails(
id int primary key auto_increment,
name varchar(30) not null,
industry int,
foreign key (industry) references industry(id)
ON DELETE SET NULL
);

DROP TABLE actorDetails;
DROP TABLE industry;

INSERT INTO industry (name) VALUES 
("Bollywood"),
("Tollywood"),
("Hollywood"),
("Kollywood"),
("Sandalwood");

insert into actordetails (name,industry) values 
("Shahrukh Khan",1),
("Salman Khan",1),
("Allu Arjun",2),
("Vijay",4),
("Yash",5),
("Chris Hemsworth",3),
("Robert Downey Jr.",3),
("Scarlett Johansson",3),
("Katrina Kaif",1),
("Deepika Padukone",1),
("Prabhas",2),
("Mahesh Babu",2),
("Ajith Kumar",4),
("Samantha Akkineni",2),
("Nayanthara",4);

select * from actordetails;
select * from industry;

delete from industry where id=1;
update industry set id=30 where id=3;