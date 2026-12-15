alter table cars add is_sold boolean default false;

update cars
set is_sold = true
where id_car in (select id_car from car_orders);

select * from car_orders;
select * from cars;

begin transaction;
    insert into car_orders(id_car, id_customer, registration_date, delivery_date)
    values ('77777777','222222222222', now() , now() + interval '6' month);

    update cars
    set is_sold = true
    where id_car = '77777777';
commit ;

-----------------------------------------------------------

select * from piece_orders;
select * from supply;

begin transaction ;
    insert into piece_orders(id_piece, id_customer, registration_date, delivery_date,number)
    values (8,'222222222222', now() , now() + interval '6' day, 1);

    update supply
    set number_of_inventory = number_of_inventory - 1
    where id_piece = 8;

commit ;
