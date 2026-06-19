--creating unnormalized table
create table order_unnormalized
(orderid int,
customername varchar(100),
products varchar(100),
city varchar (100));

insert into order_unnormalized values 
(1,'ALI','LAPTOP,MOUSE','LAHORE'),
(2,'SANA','PHONE,CHARGER','FSD');
SELECT * FROM order_unnormalized;

--normalised 1NF table
create table orders_1NF
(orderid int,
customername varchar(100),
products varchar(100),
city varchar (100));
insert into orders_1NF values 
(1,'ALI','LAPTOP','LAHORE'),
(1,'ALI','MOUSE','LAHORE'),
(2,'SANA','PHONE','FSD'),
(2,'SANA','CHARGER','FSD');
SELECT * FROM orders_1NF;

--normalised 2NF table
create table customers
(orderid int,
customername varchar(100),
city varchar (100));

insert into customers values
(1,'ali','lahore'),
(2,'Sara','Karachi');
select * from customers;
create table orders
(orderid int,
product varchar(100));
insert into orders values
(1,'Laptop'),
(1,'MOUSE'),
(2,'Phone'),
(2,'Charger');
select * from orders;
