Create database Financiera
go

Create table user_data(
user_id int primary key,
name varchar (250),
last_name varchar (250),
dni char (9),

)

Create table type_movements(
movements_id int primary key,
movements_type varchar (250)
)

Create table user_movements (
user_id int,
movements_id int,
amount decimal(10,2),
fecha date,
Foreign Key (user_id) REFERENCES user_data (user_id)
)



