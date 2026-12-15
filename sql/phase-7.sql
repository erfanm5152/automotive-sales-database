do
$$
    declare
        number_of_zero integer;
    begin
        select count(*)
        into number_of_zero
        from supply
        where number_of_inventory <= 0;

        assert number_of_zero <= 0, 'check for number of inventory ==> assert';
    end
$$;

-----------------------------------------------------------------

do
$$
    declare
        number_orders integer;

    begin

        select count(*)
        into number_orders
        from (select id_car, count(*) from car_orders group by (id_car)) as car_count_order(id_car, number)
        where number > 1;

        assert number_orders = 0, 'check for number of car orders ==> assert';
    end
$$;

