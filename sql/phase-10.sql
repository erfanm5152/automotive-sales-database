create table brand_logs(
    id SERIAL PRIMARY KEY ,
    brand_id  integer ,
    old_name varchar(30),
    new_name varchar(30),
    changed_at date
);

create or replace FUNCTION insert_brand_func() RETURNS TRIGGER AS $_$
begin
    insert into brand_logs(brand_id, old_name, new_name, changed_at)
    VALUES (new.id_model , null , new.brand, now()) ;
    Return new;
end;$_$ LANGUAGE 'plpgsql';

create or replace trigger insert_new_brand
    after insert on models FOR EACH ROW execute procedure insert_brand_func();
------------------------------------------------------

create or replace FUNCTION update_brand_func() RETURNS TRIGGER AS $_$
begin
    update brand_logs
    set brand_id = new.id_model , old_name = old.brand ,
        new_name = new.brand , changed_at = now()
    where brand_id = old.id_model;
    return new;

end;$_$ LANGUAGE 'plpgsql';

create or replace trigger update_brand
    after update on models FOR EACH ROW execute procedure update_brand_func();

insert into models( name_model, brand)
values ('sx','tiba');

update models
set brand = 'tiba2'
where brand = 'tiba';

insert into models( name_model, brand)
values ('tu5','pars');

update models
set id_model = 222
where models.id_model = 7;

select * from models;
select * from brand_logs;