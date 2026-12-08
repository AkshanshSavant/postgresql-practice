select * from person;

select * from person_table;

-------Alter Query------------

---------Altering Column---------------
-----Add or Drop Column---------------
ALTER TABLE person
ADD COLUMN age INT DEFAULT 0;

ALTER TABLE person
DROP COLUMN age;

----Rename Column-----------------
ALTER TABLE person
RENAME COLUMN fname to name;

---Rename Table----------
ALTER TABLE person
RENAME TO person_table;

ALTER TABLE person_table
RENAME TO person;

----Changing Datatypes, Defaults, Not nulls and all for columns-----------
ALTER TABLE person
ALTER COLUMN name
SET DATA TYPE varchar(150);

----Adding Default----------
ALTER TABLE person
ALTER COLUMN name
SET DEFAULT 'Unknown';

---Setting Not Null-----------
ALTER TABLE person
ALTER COLUMN id
SET NOT NULL; 

-----Dropping NOT NULL and DEFAULT----------
ALTER TABLE person 
ALTER COLUMN name
DROP DEFAULT;

ALTER TABLE person 
ALTER COLUMN id
DROP NOT NULL;

--------CHECK CONSTRAINTS-----------
ALTER TABLE person 
ADD COLUMN mobile VARCHAR(150)
CHECK (LENGTH(mobile) >= 10);

ALTER TABLE person 
ALTER COLUMN mobile
SET DATA TYPE VARCHAR(15)

---check constraints violates---------
INSERT INTO person(mobile)
VALUES
(123)

----check constraints works----------
INSERT INTO person(mobile)
VALUES
(1234567890)

-----Dropping a constraints----------------
ALTER TABLE person
DROP CONSTRAINT person_mobile_check;

ALTER TABLE person 
DROP CONSTRAINT id_not_null;

-----Adding constraint using another way-----------
ALTER TABLE person 
ADD COLUMN mobile VARCHAR(15);

ALTER TABLE person
ADD CONSTRAINT mobile_number_less_than_10digits 
CHECK (LENGTH(mobile) >= 10);

INSERT INTO person(mobile)
VALUES (123);

INSERT INTO person(mobile)
VALUES (1234567890);

