create database assignments2;
use assignments2;
create table nobel_win
(year int,
subject varchar(25),
winner varchar(25),
country varchar(25),
category varchar(25));
desc nobel_win;

select * from nobel_win;
truncate table nobel_win; #TABLE WAS RUN TWICE BY MISTAKE SO WE HAD TO TRUNCATE AND RUN AGAIN
insert into nobel_win(year,subject,winner,country,category)
values
(1970,'Physics','Hannes Alfven','Sweden','Scientist'),
(1970,'Physics','Louis Neel','France','Scientist'),
(1970,'Chemistry','Luis Federico Leloir','France','Scientist'),
(1970,'Physiology','Ulf von Euler','Sweden','Scientist'),
(1970,'Physiology','Bernard Katz','Germany','Scientist'),
(1970,'Literature','Aleksandr Solzhenitsyn','Russia','Linguist'),
(1970,'Economics','Paul Samuelson','USA','Economist'),
(1970,'Physiology','Julius Axelrod','USA','Scientist'),
(1971,'Physics','Dennis Gabor','Hungary','Scientist'),
(1971,'Chemistry','Gerhard Herzberg','Germany','Scientist'),
(1971,'Peace','Willy Brandt','Germany',	'Chancellor'),
(1971,'Literature','Pablo Neruda','Chile','Linguist'),
(1971,'Economics','Simon Kuznets','Russia','Economist'),
(1978,'Peace','Anwar al-Sadat','Egypt','President'),
(1978,'Peace','Menachem Begin','Israel','Prime Minister'),
(1987,'Chemistry','Donald J. Cram','USA','Scientist'),
(1987,'Chemistry','Jean-Marie Lehn','France','Scientist'),
(1987,'Physiology','Susumu Tonegawa','Japan','Scientist'),
(1994,'Economics','Reinhard Selten','Germany','Economist'),
(1994,'Peace','Yitzhak Rabin','Israel','Prime Minister'),
(1987,'Physics','Johannes Georg Bednorz','Germany','Scientist'),
(1987,'Literature','Joseph Brodsky','Russia','Linguist'),
(1987,'Economics','Robert Solow','USA','Economist'),
(1994,'Literature','Kenzaburo Oe','Japan','Linguist');

#Q12 find winners for the yr 1970 ,(return year,sub,winners)
select year,subject,winner
from nobel_win
where year=1970;

#Q13 find winner in literature for 1971,(return winner)
select winner from nobel_win
where year=1971 and subject ='literature';

#Q14 return year, subject of dennis gabor
select year,subject
from nobel_win
where winner='dennis gabor';

#Q15 winner from physics since 1950 (return winner)
select winner from nobel_win
where subject='physics' and year>=1950;

#Q16 yr,sub,winner,country between 1965-1975 for chemistry
select year,subject,winner,country
from nobel_win
where subject='chemistry' and year between 1965 and  1975;

#Q17 pm winners all details since 1972
select * from nobel_win
where category='prime minister' and year>=1972;  #ASK HOW TO REMOVE DUPLICATE or to remove values that are run again in the table???? ??>>>> #drop table nobel_win and then run back all the data #SEE TRUNCATE TABLE ABOVE 

#Q18 string question 
select * from nobel_win
where winner like 'louis%';

#Q19 combined winners of physics and economics for 1970 and 1971
select * from nobel_win
where subject in('physics','economics')
and
year in(1970,1971);

#Q20 winners of 1970 excluding subjects physiology and economics
select * from nobel_win
where subject not in('physiology','economics')
and
year=1970;

#______________________________________________________________
#Q11 testtable write SQL query to find those rows where col contains the escape character underscore _

create table testtable
(name varchar(50));

desc testtable;
select * from testtable;

insert into testtable values 
("A001/DJ-402\44_/100/2015"),
("A001_\DJ-402\44_/100/2015"),
("A001_DJ-402-2014-2015"),
("A002_DJ-401-2014-2015"),
("A001/DJ_401"),
("A001/DJ_402\44"),
("A001/DJ_402\44\2015"),
("A001/DJ-402%45\2015/200"),
("A001/DJ_402\45\2015%100"),
("A001/DJ_402%45\2015/300"),
("A001/DJ402\44");

truncate table testtable;


describe testtable;

select * from testtable
where name like '%/_%' escape '/';

#____________________________________________________________


use assignments;
#assignment 2 orders questions
#Q11 return ord no,date and amount of 5001

# TABLE ORDERS Q&A
select * from orders;

#Q11 orders
select ord_no, ord_date, purch_amt
from orders
where salesman_id = 5001;

#Q1 total purch amt
select sum(purch_amt) as `total_purchase_amount` from orders;

#Q2 avg purchase amt
select avg(purch_amt) as `average_purchase_amount` from orders;
 
#Q6 select
select * from orders
where purch_amt between 500 and 4000 and purch_amt not in (948.50,1983.43);

#Q3 unique salesman
select count(distinct salesman_id) as `number_of_unique_salesman` from orders;

#TABLE SALESMAN Q&A 
select * from salesman;

#Q1 and 2 are same
select * from salesman
where city='paris' or city='rome';

#Q3 salesman from cities other than rome or paris
select * from salesman
where city not in('paris','rome');

#Q5 commission between 12-14
select * from salesman
where commission between 12 and 14;

#Q7 name begin with any letter between A and L not inclusive???????????????
select * from salesman
where name between 'b%' and 'k%';

#Q8 details of salespeople except those whose names begin with any letter between A and M
select * from salesman
where name between 'n%' and 'Z%';

#CUSTOMER TABLE Q&alter
select * from customer;

#Q4 3007,3008 or 3009 details
select * from customer
where customer_id=3007 or customer_id=3008 or customer_id=3009;

#Q9 name starts from B 
select * from customer
where cust_name like 'b%';

#Q10 name ends with n
select * from customer
where cust_name like '%n';