#please set Retail database to default schema

#Connection name: Used the computers localhost did not create a new connection.
#Username: root
#password: 2005

create database RetailDatabase;
use RetailDatabase;

create table  Customers ( 
OrderId INT AUTO_INCREMENT PRIMARY KEY ,
customerName varchar (100),
product varchar(100),
quantity varchar(100)

);

select * from Customers;