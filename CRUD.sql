INSERT INTO actors (id, name, age) value (1, "Vijay", 54),(2,"Ajith",55);
INSERT INTO actors (id, name, age) value (3, "Surya", 53);

INSERT INTO actors (id, name, age) value (4, "Kamal", 68),(5,"Rajini",72),(6,"Vikram",54),(7,"Dhanush",39),(8,"Sivakarthikeyan",36),(9,"Suriya",46),(10,"Karthi",42),(11,"Arya",39),(12,"Vijay Sethupathi",45),(13,"Jayam Ravi",40),(14,"STR",37),(15,"Nayanthara",35),(16,"Trisha",38),(17,"Samantha",34),(18,"Keerthy Suresh",27),(19,"Anushka Shetty",39),(20,"Tamannaah Bhatia",33);

select * from actors where name="Kamal";
select * from actors;

UPDATE actors set age=70 where name="Kamal";
UPDATE actors set age=71, name="kamal haasan";
DELETE FROM actors WHERE id=15;
SET SQL_SAFE_UPDATES=1;
