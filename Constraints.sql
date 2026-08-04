USE julybatch2;

CREATE TABLE cricketer (
id int primary key auto_increment,
name varchar(30) not null,
email varchar(100) unique not null,
isActive boolean default 1,
noOfCent int not null CHECK (noOfCent>10)
);

INSERT INTO cricketer (name, email, isActive, noOfCent) VALUES
('Sachin Tendulkar', 'sachin@example.com', 0, 100),
('Virat Kohli', 'virat@example.com', 1, 87),
('MS Dhoni', 'ms@example.com', 1, 75);

SELECT * from cricketer;

INSERT INTO cricketer (name, email, noOfCent) VALUES 
('Jasprit Bumrah', 'jasprit@example.com', 0);


CREATE TABLE jersey (
id int primary key auto_increment,
jersey int not null,
playerId int not null,
foreign key (playerId) references cricketer(id)
);

INSERT INTO jersey (jersey, playerId) values 
(450,40);