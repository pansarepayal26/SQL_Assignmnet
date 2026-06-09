create database assignments;

use assignments;

create table countries
(country_id int,
country_name varchar(25),
region_id varchar(20));

create table if not exists countries
(country_id int,
country_name varchar(25),
region_id varchar(20));

select 'This is SQL Exercise, 
Practice and Solution'
as msg;

select 1,2,3 as tables;

select 10+15;

select 10-15;

create table salesman
(salesman_id int,
name varchar(25),
city varchar (20),
commission decimal(4,2));

desc salesman ;

insert into salesman(salesman_id,name,city,commission)
values
(5001,"James Hoog","New York",15),
(5002,"Nail Knite","Paris",13),
(5005,"Pit Alex","London",11),
(5006,"Mc Lyon","paris",14),
(5007,"Paul Adam","Rome",13),
(5003,"Lauson Hen","San Jose",12);

select name,commission
from salesman;

use assignments;
create table orders
(ord_no int,
purch_amt int,
ord_date date,
customer_id int,
salesman_id int);

desc orders;
drop table orders;
alter table orders
modify purch_amt decimal(7,2);

insert into orders(ord_no,purch_amt,ord_date,customer_id,salesman_id)
values
(70001,150.5,'2012-10-05',3005,5002),
(70009,270.65,'2012-09-10',3001,5005),
(70002,65.26,'2012-10-05',3002,5001),
(70004,110.5,'2012-08-17',3009,5003),
(70007,948.5,'2012-09-10',3005,5002),
(70005,2400.6,'2012-07-27',3007,5001),
(70008,5760,'2012-09-10',3002,5001),
(70010,1983.43,'2012-10-10',3004,5006),
(70003,2480.4,'2012-10-10',3009,5003),
(70012,250.45,'2012-06-27',3008,5002),
(70011,75.29,'2012-08-17',3003,5007),
(70013,3045.6,'2012-04-25',3002,5001);

select * from orders;

#Q8 ANS IS 77 NOT 78 AND 79
select distinct `salesman_id` from orders;
select count(`salesman_id`) from orders;
select count(distinct `salesman_id`) from orders;

select * from salesman
where city="paris"; 
#but this is not an ans to q9 bcoz it is showing commission and id too, we only want name from paris so

#Q9 answer
select name,city
from salesman
where city='paris';

create table customer
(customer_id int,
cust_name varchar(20),
city varchar(20),
grade int,
salesman_id int);

desc customer;

insert into customer(customer_id,cust_name,city,grade,salesman_id)
values
(3002,'Nick Rimando','New York',100,5001),
(3007,'Brad Devis','New York',200,5001),
(3005,'Graham Zusi','California',200,5002),
(3008,'Julian Green','London',300,5002),
(3004,'Fabian Johnson','Paris',300,5006),
(3009,'Geoff Cameron','Berlin',100,5003),
(3003,'Joky Altidor','Moscow',200,5007),
(3001,'Brad Guzan','London',0,5005);

show tables;

use assignments;



# HERE 3001 WAS DELETED BCOZ GRADE WAS BLANK INSTEAD OF 0 SO HAD TO DELETE IT but for this 3001 was unique everywhere you cant delete like this
delete FROM CUSTOMER
WHERE customer_id = 3001;

select * FROM CUSTOMER;

SET SQL_SAFE_UPDATES= 0;

INSERT into customer(CUSTOMER_ID,CUST_NAME,CITY,salesman_ID) 
values 
(3001,'Brad Guzan','London',5005);

#assignments 2 answer>>>>>>
select * from customer
where grade=200;

# this is from assignments2

#Q20 FIND CUSTOMER WITHOUT GRADE VALUE 
select * from customer where grade IS NULL;

#Q21 FIND ALL CUSTOMER WITH GRADE VALUES
select * from customer where grade IS NOT NULL;