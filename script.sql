create table Pelicula(
  id int not null auto_increment,
  titulo varchar(50) not null,
  genero varchar(50) not null,
  duracion int not null,
  clasificacion enum ('PG-13', 'G') not null,
  primary key (id)
);

create table Funcion(
  id int not null auto_increment,
  fecha date not null,
  hora time not null,
  pelicula_fk int not null,
  sala_fk int not null,
  primary key (id),
  foreign key (pelicula_fk) references Pelicula(id),
  foreign key (sala_fk) references Sala(id)
);

create table Sala(
  id int not null auto_increment,
  nombre varchar(50) not null,
  capacidad int not null,
  primary key (id)
);

create table Venta(
  id int not null auto_increment,
  monto double not null,
  funcion_fk int not null,
  cliente_fk int not null,
  primary key (id),
  foreign key (funcion_fk) references Funcion,
  foreign key (cliente_fk) references Cliente
)

create table Cliente(
  id int not null auto_increment,
  nombre varchar(50) not null,
  correo varchar(50) not null,
  telefono varchar(50) not null,
  primary key (id),
);

create table Pago(
  id int not null auto_increment,
  medio_pago enum('tarjeta_credito', 'efectivo', 'nequi') not null
);

Show tables;
desc Pelicula;
desc Funcion;
desc Sala;
desc Venta;
desc Cliente;
desc Pago;

insert into Pelicula(Pelicula) values ('Inception'), ('The Lion King');
select * from Pelicula;

insert into Funcion (id, fecha, hora, pelicula_fk, sala_fk)
 values (1, "2025-12-12", "3pm", 1, 3)
select * from Funcion;

insert into Sala (id, nombre, capacidad)
 values (1, "Sala 1", 100)
select * from Sala;

insert into Venta (id, monto, funcion_fk, cliente_fk)
 values (1, 15000, 1, 2)
select * from Venta;

insert into Cliente (id, nombre, correo, telefono)
 values (2, "Sergio Pinto", "sp@gmail.com", "3122424244")
select * from Cliente;

insert into 
