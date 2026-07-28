use julybatch2;


INSERT INTO actors (id, name, age) value (1, "Vijay", 54),(2,"Ajith",55);
INSERT INTO actors (id, name, age) value (21, "PersonX", 72);

INSERT INTO actors (id, name, age) value (4, "Kamal", 68),(5,"Rajini",72),(6,"Vikram",54),(7,"Dhanush",39),(8,"Sivakarthikeyan",36),(9,"Suriya",46),(10,"Karthi",42),(11,"Arya",39),(12,"Vijay Sethupathi",45),(13,"Jayam Ravi",40),(14,"STR",37),(15,"Nayanthara",35),(16,"Trisha",38),(17,"Samantha",34),(18,"Keerthy Suresh",27),(19,"Anushka Shetty",39),(20,"Tamannaah Bhatia",33);

select * from actors where age>45 AND id>10;
select * from actors where age>45 OR id>10;
select * from actors where not age>45;
select * from actors where age NOT IN (22,33,44,55,66,77,88,99,54,65);
select * from actors where not age BETWEEN 44 and 64;

select * from actors where name like "___a";
select * from actors order by age asc;

select * from actors where age>50 limit 3;
select * from actors limit 30 offset 7;

SELECT * FROM actors
ORDER BY age DESC
LIMIT 2;