use julybatch2;


CREATE TABLE products (
id int primary key auto_increment,
name varchar(30) not null,
price float not null,
category enum("groc","gadget","fruit")
);


insert into products (name, price, category) values
("apple", 20, "fruit"),
("banana", 10, "fruit"),
("mango", 30, "fruit"),
("laptop", 50000, "gadget"),
("mobile", 20000, "gadget"),
("tv", 30000, "gadget"),
("rice", 40, "groc"),
("wheat", 30, "groc"),
("sugar", 50, "groc"),
("salt", 20, "groc"),
("onion", 15, "groc"),
("potato", 10, "groc"),
("grapes", 25, "fruit"),
("peach", 35, "fruit"),
("camera", 15000, "gadget"),
("headphones", 2000, "gadget"),
("keyboard", 1500, "gadget");


select * from products;

select count(name) from products;
select sum(id) from products;
select avg(price) from products where price>avg(price);
select max(price) from products;
select min(price) as result from products;

select max(price),min(price),avg(price),count(*) from products;
select name, max(price) from products;

select category,count(*) from products group by category;
select category,avg(price) from products group by category HAVING avg(price)>50;

select * from actors;


SELECT * FROM actors
ORDER BY age DESC;

select max(age) from actors;
select * from actors where age=72;