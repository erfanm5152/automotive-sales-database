---1
create view supplier_supplies as
select *
from (pieces natural join supply)
         natural join (producers natural join addresses);
select * from supplier_supplies;
------------------------------------------------------------------------
---2-1
create view customer_orders_pieces as
select *
from ((customers natural join piece_orders) natural join pieces)
         natural join addresses;

select * from customer_orders_pieces;
--***********************************************************************

create view customer_orders_cars as
select *
from (((customers natural join car_orders) natural join cars) natural join models)
         natural join addresses;

select * from customer_orders_cars;
--***********************************************************************
--2-2
--- customer_orders_id moshakahasat customer va id mahsol kharidary shode ast
-- ke dar marhaleye baad ba left outer join ba cars va picess moshakhasat pieces va cars haye sefaresh dade shode be view ezafe mishavad

create view customer_orders_id as
select first_name, last_name, phone_number,id_customer, registration_date, delivery_date, id_address, state, city, street, alley, plaque , id_piece::char as id_purchase_product
from ((customers natural join piece_orders) natural join pieces)
         natural join addresses
union
select first_name, last_name, phone_number,id_customer, registration_date, delivery_date, id_address, state, city, street, alley, plaque , id_car as id_purchase_product
from (((customers natural join car_orders) natural join cars) natural join models)
         natural join addresses;


create or replace view customer_orders as
select *
from( customer_orders_id left outer join cars on id_purchase_product = id_car natural left outer join models  )
    left outer join  (pieces natural join supply) on id_purchase_product:: int = id_piece;
    ;

select * from customer_orders;
--------------------------------------------------------------------------
---3
create view car_brand_model as
select * from models natural join cars;

select * from car_brand_model;