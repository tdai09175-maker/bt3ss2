create database Developers;

use Developers;

create table customers(
Fullname varchar(200) not null,
Age int not null check(age>0),
IdCustomers int primary key
);

create table orders(
IdProduct varchar(200) primary key not null,
DateOrder datetime  default current_timestamp,
total int check(total>0) not null,
IdCustomers int,
foreign key (IdCustomers) references customers(IdCustomers)
);


