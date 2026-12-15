create database iranKhodro;
\connect irankhodro


create table addresses
(
    id_address     SERIAL PRIMARY KEY,
    state  varchar(20)   not null,
    city   varchar(20)   not null,
    street varchar(20)   not null,
    alley  varchar(20),
    plaque numeric(4, 0) not null
);

create table customers
(
    id_customer           char(12) PRIMARY KEY,
    first_name   varchar(20),
    last_name    varchar(20) not null,
    phone_number char(11)    not null,
    id_address   integer     not null,
    foreign key (id_address) references addresses (id_address)
);

create table producers
(
    id_producer             SERIAL PRIMARY KEY,
    name_producer           varchar(50) not null,
    boss_firs_name varchar(20),
    boss_last_name varchar(20) not null,
    id_address     integer     not null,
    foreign key (id_address) references addresses (id_address)
);

create table models
(
    id_model    SERIAL PRIMARY KEY,
    name_model  varchar(20) not null,
    brand varchar(20) not null
);

create table cars
(
    id_car       char(8) PRIMARY KEY,
    id_model integer     not null,
    color    varchar(20) not null,
    type     varchar(10) not null,
    check ( type in ('manual', 'auto')),
    foreign key (id_model) references models (id_model)
);

create table pieces
(
    id_piece    SERIAL PRIMARY KEY,
    name_piece  varchar(20) not null,
    price integer     not null
);

create table pieces_model
(
    id_model integer  ,
    id_piece integer  ,
    number   integer not null default 1,
    PRIMARY KEY (id_model, id_piece),
    foreign key (id_model) references models (id_model),
    foreign key (id_piece) references pieces (id_piece)
);

create table supply
(
    id_piece            integer PRIMARY KEY,
    id_producer         integer not null,
    number_of_inventory integer not null,
    start_date          date    not null default now(),
    end_date            date    not null,
    check ( start_date <= end_date ),
    foreign key (id_producer) references producers (id_producer),
    foreign key (id_piece) references pieces (id_piece)
);

create table car_orders
(
    id_car            char(8) PRIMARY KEY,
    id_customer       char(12) not null,
    registration_date date     not null default now(),
    delivery_date     date     not null,
    check ( registration_date <= delivery_date ),
    foreign key (id_car) references cars (id_car),
    foreign key (id_customer) references customers (id_customer)
);

create table piece_orders
(
    id_order                SERIAL PRIMARY KEY,
    id_piece          INTEGER  not null,
    id_customer       char(12) not null,
    registration_date date     not null default now(),
    delivery_date     date     not null,
    number            integer  not null default 1,
    check ( registration_date <= piece_orders.delivery_date ),
    foreign key (id_piece) references pieces (id_piece),
    foreign key (id_customer) references customers (id_customer)
);
