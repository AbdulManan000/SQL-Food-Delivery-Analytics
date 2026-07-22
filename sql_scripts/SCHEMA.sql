/*
--------------------------------------------
Food Delivery Database Project

Database Name:
food_delivery

Run this once:

CREATE DATABASE food_delivery;

Then connect to the database and execute this file.
--------------------------------------------
*/


--USER DEFINED DATA TYPES--
DROP TYPE IF EXISTS payment_status;
DROP TYPE IF EXISTS payment_method;
DROP TYPE IF EXISTS order_status;

create type order_status AS ENUM ('delivered', 'pending', 'cancelled');
create type payment_method AS ENUM ('cash', 'card', 'online');
create type payment_status as ENUM('paid','pending','failed','refunded');

--DROP TABLES---
drop table if exists payments;
drop table if exists order_items;
drop table if exists orders;
drop table if exists items;
drop table if exists restaurants ;
drop table if exists  riders ;
drop table if exists customers;



--CUSTOMER TABLE STUCTURE--
create table customers (
ID SERIAL primary key,
NAME VARCHAR(20) not null ,
AGE INT not null check (AGE > 0),
SIGN_UP_DATE DATE not null ,
PHONE_NUMBER VARCHAR(20) not null unique,
CITY VARCHAR(20) not null
);




--RIDER TABLE STUCTURE--
create table riders (
ID SERIAL primary key,
NAME VARCHAR(20) not null ,
AGE INT not null check (AGE > 0),
SALARY INT not null check (SALARY >= 0) ,
VEHICLE_TYPE VARCHAR(15) not null,
JOINING_DATE DATE not null ,
PHONE_NUMBER VARCHAR(20) not null unique  ,
CITY VARCHAR(20) not null
);


--RESTAURANT TABLE STUCUTRE--
create table restaurants (
ID SERIAL primary key,
NAME VARCHAR(20) not null ,
REGISTRATION_DATE DATE not  null,
OPENING_TIME TIME not null,
CLOSING_TIME TIME not null,
CITY VARCHAR(20) not null,
is_active BOOLEAN not null default true
);


--ITEMS TABLE STUCTURE--
create table items(
ID SERIAL primary key,
RESTAURANT_ID INT not null,
NAME VARCHAR(20) not null,
CATEGORY VARCHAR(20) not null,
SUB_CATEGORY VARCHAR(20) not null,
PRICE INT  not null check (PRICE >=0),
is_active BOOLEAN not null default true,

foreign key (RESTAURANT_ID) references restaurants(id)
on update cascade 
on delete no action
);




--ORDERS TABLE STUCTURE--

create table orders (
ID SERIAL primary key,
customer_id INT not null,
rider_id INT not null,
order_time TIMESTAMP not null ,
delivery_time TIMESTAMP ,
STATUS  order_status not null ,
DELIVERY_CITY VARCHAR(20) not null,
rider_rating NUMERIC(2,1)  check (rider_rating >0 and rider_rating<=5),
food_rating NUMERIC(2,1)  check (food_rating >0 and food_rating<=5),


foreign key (customer_id) references customers(id)
on update cascade 
on delete no action,

foreign key (rider_id) references riders(id)
on update cascade 
on delete no action

);


--ORDER ITEMS TABLE STUCTURE--
create table order_items(
ORDER_ID INT not null,
ITEM_ID INT not null,
QUANTITY smallint not null,
PRICE_AT_PURCHASE INT not null check(PRICE_AT_PURCHASE>=0),

primary key (ORDER_ID,ITEM_ID),

foreign key (ORDER_ID) references  orders(id)
on update cascade 
on delete no action,

foreign key (ITEM_ID) references  items(id)
on update cascade 
on delete no action



);

--PAYMENTS TABLE STUCTURE--


create table payments(
ID SERIAL primary key,
ORDER_ID INT not null,
method payment_method not null ,
STATUS payment_status not null,
amount INT not null,

foreign key (ORDER_ID) references  orders(id)
on update cascade 
on delete no action

);





