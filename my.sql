

create database xn_8;
alter database xn_8 rename to courses;

\c courses
 

create table "auth" (
"id" serial primary key,
"username" varchar(50) not null,
"email" varchar(100) not null
 );

alter table "auth" rename to "users";

    create table "auth" (
    "id" serial primary key,
    "username" varchar(50) not null,
    "email" varchar(100) not null
    )

create database xn_8;

drop database xn_8;


select * from "users";

alter table "users" add column "password" varchar(100);

alter table "users" add column "age" int;

alter table "users"  drop column "age";

insert into "users" ("username", "email", "password") values ('goal', 'ronaldo@gmail.com', 'ronaldo');

select * from "users";

select "username" form "users";

select "username", "email" from "users";

insert into "users" ("username", "email", "password") values ('Ego', 'Ego@gmail.com', 'Egospassword'), ('ali', 'ali@gmail.com', '12345678'), ('Muahmmad', 'muhammad@gmail.com', 'Muha1293');

alter table "users" add column "age" int;

select * from "users" where "id" = '1';

select * from "users" where "username" = 'jony';

update "users" set "userame" = 'ronaldo' where "username" = 'goal';

select * from "users";

update "users" set "email" = 'ronaldo11@gmail.com', "password" = '1234',  where "email" = 'ronaldo@gmail.com';

delete from "users" where "id" = '1';

create extension if not exists pgcrypto;

drop table "users";


drop table "auth" if exists;

create table "auth" (
    "id" varchar(255) primary key default gen_random_uuid(),
    "username" varchar(50) not null,
);

insert into "auth" ("username") values ('goal'), ('ronaldo'), ('ronaldo');

select * from "auth";   


##Homework##

// CARS //

SELECT 1 FROM pg_database WHERE datname='car';

CREATE DATABASE car;

CREATE TABLE if NOT EXISTS "cars" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(55) NOT NULL,
    "speed" INTEGER NOT NULL,
    "color" VARCHAR(30) NOT NULL,
    "price" NUMERIC(10,2) NOT NULL,
    "age" INTEGER NOT NULL    
);

\c car;

SELECT * FROM "cars"; 

INSERT INTO "cars" ("name", "speed", "color", "price", "age") 
VALUES ('Audi', 200, 'black', 5000.00, 5), 
('Mercedes', 180, 'grau', 9999.99, 1);

INSERT INTO "cars" ("name", "speed", "color", "price", "age") 
VALUES ('Mersedes', 220, 'black', 8500.50, 2), 
('Bugatti', 210, 'white', 11000.00, 88);

ALTER TABLE "cars" ADD column "description" TEXT;

ALTER TABLE "cars" rename column "speed" to "max_speed";

ALTER TABLE "cars"
DROP column "description",
DROP column "age";

SELECT * FROM "cars" WHERE "id" = 1; 

SELECT * FROM "cars" WHERE "name" = 'Mersedes';

UPDATE "cars" SET "name" = 'Tesla', "price" = 10000.00 WHERE "id" = 1;

INSERT INTO "cars" ("name", "max_speed", "color", "price")
VALUES ('Ferrari', 300, 'red', 120000.00);

DELETE FROM "cars" WHERE "name" = 'Mercedes';


// FRUIT //

CREATE DATABASE fruit;

\c fruit;

CREATE TABLE if NOT EXISTS "fruits" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(55) NOT NULL,
    "continent" INTEGER NOT NULL,
    "weight" NUMERIC(10,2) NOT NULL,
    "price" NUMERIC(10,2) NOT NULL,
    "description" TEXT NOT NULL 
);

SELECT * FROM "fruits";

INSERT INTO "fruits" ("name", "continent", "weight", "price", "description")
VALUES ('apple', 120, 9.00, 5.49, 'sGood sort olma for pie and juice'),
('banana', 200, 10.00, 8.90, 'new and fresh'),
('orange', 90, 5.00, 6.00, 'just try this orange you will love it'),   
('lemon', 50, 7.00, 7.10, 'sour lemon for your health');

ALTER TABLE "fruits" ADD column "age" varchar(20);

ALTER TABLE "fruits" rename column "age" to "color";

ALTER TABLE "fruits"
DROP column "color";

SELECT * FROM "fruits";

SELECT * FROM "fruits" WHERE "name" = 'apple';

UPDATE "fruits" SET "price" = 1.00,
"description" = 'Fresh and crispy apple'
WHERE "name" = 'apple';

DELETE FROM "fruits" WHERE "name" = 'banana';




// animal //

CREATE DATABASE animal;

\c animal;

CREATE TABLE if NOT EXISTS "animals" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(55) NOT NULL,
    "continent" VARCHAR(55) NOT NULL,
    "age" INTEGER NOT NULL
);

SELECT * FROM "animals";

INSERT INTO "animals" ("name", "continent", "age")
VALUES ('dog', 'all continent', 1),
('cat', 'all continent', 1),
('anaconda', 'south amarica', 3),
('lion', 'africa', 4),
('panda', 'asia', 3),
('pingvin', 'antarctica', 1),
('bear', 'north america, asia, europe', 6);

ALTER TABLE "animals" ADD column "weight" NUMERIC(10,2);

UPDATE "animals" SET "weight" = 10.00
WHERE "name" = 'panda';

ALTER TABLE "animals" rename column "weight" to "price";

ALTER TABLE "animals"
DROP column "price";

SELECT * FROM "animals";

SELECT * FROM "animals" WHERE "name" = 'anaconda';

UPDATE "animals" SET "continent" = 'china'
WHERE "name" = 'panda';

DELETE FROM "animals" WHERE "name" = 'cat';