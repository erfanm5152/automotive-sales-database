insert into addresses(state, city, street, plaque)
values ('London','London','212 Baker Street',212);

insert into customers(id_customer, first_name, last_name, phone_number, id_address)
values ('123456781011','sherlock','holmes','44796268462',21);

insert into car_orders(id_car, id_customer, registration_date, delivery_date)
values ('99999999','123456781011',now(),now() + interval '5' day);

update customers
set phone_number = '44734278008' --447342780080 sefr akhar ra hazf kardam
where id_customer= '123456781011';

-- triger baraye hazf address hay customer haei ke hazf mishavand
create or replace FUNCTION delete_address_func() RETURNS TRIGGER AS $_$
begin
    delete from addresses where addresses.id_address = OLD.id_address;
    return old;
end;$_$ LANGUAGE 'plpgsql';

create trigger delete_address_after_delete_customer
    after delete on customers FOR EACH ROW execute procedure delete_address_func();



delete from customers
where customers.id_customer not in (
    (select distinct id_customer from car_orders)
    union
    (select distinct id_customer from piece_orders)
    )