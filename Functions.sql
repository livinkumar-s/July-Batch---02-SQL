USE julybatch2;

SELECT id as actorId, name as actorName FROM actors;

SELECT "Hello" as result1,123 as result2;

SELECT round(4.5346245342,2) as result;
SELECT floor(4.999999) as result;
SELECT ceil(4.0000000001) as result;
SELECT ABS(54) as result;
select mod(56,3);
SELECT SQRT(5) as result;
SELECT POWER(5,4) as result;

SELECT concat("Hello"," ","World") as result;
SELECT length("Hello world") as result;
SELECT UPPER(concat("Hello"," ","World")) as result;
SELECT LOWER(concat("Hello"," ","World")) as result;
SELECT REPLACE("Hello Hello Hello World","Hello","hi") as result;
SELECT substring("Hello World",7,5) as result;
SELECT concat(".",TRIM("        Hello World           "),".") as result;
SELECT concat(".",LTRIM("        Hello World           "),".") as result;
SELECT concat(".",RTRIM("        Hello World           "),".") as result;
SELECT reverse("HELLO");
SELECT REPEAT("Hi",4);
SELECT LPAD("Hello",10," ");
SELECT concat(".",RPAD("Hello",10," "),".") as result;
select locate("zxz","Hello world");

SELECT curdate();
SELECT curtime();
SELECT now();
SELECT datediff("2026-07-31",curdate());

select length(name) as result from actors;

SELECT CONCAT("The actor's name is ", upper(name), '. They are ', age, 
' years old.') AS Details
FROM actors;