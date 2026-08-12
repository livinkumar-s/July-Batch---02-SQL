use julybatch2;

CREATE TABLE students (
id int primary key auto_increment,
name varchar(30) not null,
mark int not null,
dept enum ("civil","eee","ece")
);

Insert into students (name, mark, dept) values
("John", 85, "civil"),
("Alice", 90, "eee"),
("Bob", 75, "ece"),
("Eve", 95, "civil"),
("Charlie", 80, "eee"),
("David", 70, "ece"),
("Frank", 88, "civil"),
("Grace", 92, "eee"),
("Hannah", 78, "ece"),
("Ivy", 82, "civil"),
("Jack", 89, "eee"),
("Kathy", 76, "ece"),
("Leo", 91, "civil"),
("Mia", 87, "eee"),
("Nina", 79, "ece"),
("Oscar", 84, "civil"),
("Paul", 93, "eee"),
("Quinn", 81, "ece"),
("Rita", 86, "civil"),
("Sam", 94, "eee");

SELECT * from students;
select avg(mark) from students;
select * from students where mark>84.7500;

select * from students where mark>(select avg(mark) from students);

select * from students 
where mark> ANY (select mark from students where dept="civil");

select * from students 
where mark in (select mark from students where dept="eee");

SELECT * FROM students s1 where 
mark>(select avg(mark) from students where dept=s1.dept);

ALTER TABLE actors ADD COLUMN noOfMovies int;
SELECT * FROM actors;

ALTER TABLE actors modify column name varchar(100);
ALTER TABLE actors rename column noOfMovies TO movies;
ALTER TABLE actors drop column noOfMovies;

truncate table actors;