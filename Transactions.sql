use julybatch2;

CREATE TABLE bank (
bankId int primary key auto_increment,
name varchar(50) not null,
balance double not null
);

INSERT INTO bank (name, balance) VALUES
('John', 1000.00),
('Alice', 1500.00),
('Bob', 2000.00),
('Eve', 2500.00),
('Charlie', 3000.00);

select * from bank;
UPDATE bank set balance=balance+500 WHERE bankId=1;

COMMIT;
ROLLBACK;

select @@autocommit;
set autocommit=1;


START TRANSACTION;
UPDATE bank set balance=balance-500 WHERE bankId=1; 
UPDATE bank set balance=balance+500 WHERE bankId=2;


START TRANSACTION;
UPDATE bank set balance=balance-5 WHERE bankId=1; 
UPDATE bank set balance=balance+5 WHERE bankId=2;
SAVEPOINT firstTransaction;
UPDATE bank set balance=balance-100 WHERE bankId=4; 
UPDATE bank set balance=balance+100 WHERE bankId=5;
ROLLBACK TO firstTransaction;
COMMIT;
