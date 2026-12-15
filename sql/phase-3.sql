insert into addresses(state, city, street, alley, plaque)
values ('tehran', 'tehran', 'alf', 'amiri', 25),
       ('esfehan', 'esfehan', 'be', 'gol', 423),
       ('semnan', 'shahrod', 'azad', 'yekom', 10),
       ('tehran', 'tehran', 'darband', 'dovom', 123),
       ('tehran', 'tehran', 'danesh', 'sevom', 147),
       ('tehran', 'tehran', 'erad', 'panjom', 159),
       ('yazd', 'yazd', 'emaj', 'shamam', 854),
       ('boshehr', 'boshehr', 'sodi', 'shoride', 268),
       ('alborz', 'karaj', 'elmi', 'almasi', 2),
       ('alborz', 'karaj', 'omid', 'emadi', 11),
       ('semnan', 'semnan', 'niazi', 'saberi', 10),
       ('tehran', 'tehran', 'davod', 'shad', 23),
       ('tehran', 'tehran', 'imani', 'aram', 59),
       ('ghom', 'ghom', 'moghim', 'dahom', 111),
       ('khozestan', 'ahvaz', 'alirezaei', 'bistom', 222),
       ('tehran', 'tehran', 'pak', 'majid', 741),
       ('tehran', 'tehran', 'paki', 'moradi', 2135),
       ('tehran', 'tehran', 'kari', 'emami', 999),
       ('esfehan', 'esfehan', 'lazem', 'erfani', 1254),
       ('alborz', 'karaj', 'lomi', 'kohi', 1);
insert into customers(id_customer, first_name, last_name, phone_number, id_address)
values ('123456789111', 'ali', 'tali', '09123456789', 1),
       ('003456789111', 'amir', 'shajare', '09121212121', 2),
       ('123006119111', 'maryam', 'toloie', '09123333333', 3),
       ('213456690000', 'hassan', 'hassani', '09111235232', 4),
       ('223556779000', 'sam', 'ahora', '09153213213', 5),
       ('113488789000', 'emad', 'sabet', '09038516321', 6),
       ('111422789000', 'sara', 'kochi', '09381256325', 7),
       ('126666789000', 'reza', 'moradi', '09125556789', 8),
       ('125555789000', 'alireza', 'amiri', '09178956789', 9),
       ('121212789000', 'ali', 'barez', '09123456321', 10),
       ('111111111111', 'erfan', 'eskandari', '09123445694', 11),
       ('001122333333', 'mohammad', 'majd', '09123234422', 12),
       ('129898000000', 'arezo', 'shad', '09120012000', 13),
       ('999999999999', 'alireza', 'saber', '09033778899', 14),
       ('222222222222', 'amir', 'omidi', '09144556677', 15),
       ('000111222222', 'helma', 'diba', '09215635844', 16);

insert into producers(name_producer, boss_firs_name, boss_last_name, id_address)
VALUES ('rayanpardaz', 'emad', 'emadi', 17),
       ('ghate sazan', 'omid', 'omidi', 18),
       ('iransaz', 'sara', 'saraei', 19),
       ('aryasaz', 'tarlan', 'piroz', 20);

insert into models(name_model, brand)
values ('tip6', 'pejo'),
       ('tip5', 'pejo'),
       ('sx', 'pride'),
       ('ex', 'pride');

insert into cars(id_car, id_model, color, type)
values ('12345678', 1, 'blue', 'auto'),
       ('11111111', 1, 'red', 'manual'),
       ('22222222', 1, 'black', 'auto'),
       ('02312321', 2, 'blue', 'manual'),
       ('33333333', 2, 'blue', 'manual'),
       ('44444444', 2, 'white', 'auto'),
       ('55555555', 3, 'black', 'auto'),
       ('66666666', 3, 'white', 'manual'),
       ('77777777', 3, 'red', 'auto'),
       ('88888888', 4, 'black', 'auto'),
       ('99999999', 4, 'white', 'manual'),
       ('10101010', 4, 'white', 'auto'),
       ('12121212', 1, 'black', 'manual');

insert into pieces(name_piece, price)
values ('cheragh tormoz', 2000),
       ('lent tormoz', 5000),
       ('cheragh rahnam', 2100),
       ('lastic', 3000),
       ('farmon', 500),
       ('battery', 2600),
       ('safhe klaj', 5000),
       ('disc', 8000);

insert into supply(id_piece, id_producer, number_of_inventory, start_date, end_date)
values (1, 1, 2000, '2020-05-12', '2024-01-01'),
       (2, 1, 3000, '2022-06-01', '2023-01-01'),
       (3, 3, 1000, '2015-01-01', '2020-01-01'),
       (8, 3, 20000, '2013-07-03', '2021-01-01'),
       (4, 2, 5000, '2022-12-01', '2025-01-01'),
       (5, 2, 8000, '2021-11-01', '2023-12-01'),
       (7, 4, 10000, '2020-02-01', '2026-01-01'),
       (6, 4, 12000, '2018-06-22', '2019-01-01');

insert into pieces_model(id_model, id_piece, number)
values (1, 1, 2),
       (1, 2, 4),
       (1, 3, 4),
       (1, 4, 5),
       (1, 5, 1),
       (1, 6, 1),
       (1, 7, 1),
       (1, 8, 2),
       (2, 1, 2),
       (2, 2, 4),
       (2, 3, 4),
       (2, 4, 5),
       (2, 5, 1),
       (2, 6, 1),
       (2, 7, 1),
       (2, 8, 2),
       (3, 1, 2),
       (3, 2, 4),
       (3, 3, 4),
       (3, 4, 5),
       (3, 5, 1),
       (3, 6, 1),
       (3, 7, 1),
       (3, 8, 2),
       (4, 1, 2),
       (4, 2, 4),
       (4, 3, 4),
       (4, 4, 5),
       (4, 5, 1),
       (4, 6, 1),
       (4, 7, 1),
       (4, 8, 2);


insert into car_orders(id_car, id_customer, registration_date, delivery_date)
values ('11111111', '222222222222', '2022-03-01', '2022-06-01'),
       ('22222222', '111111111111', '2020-01-01', '2022-01-10'),
       ('33333333', '000111222222', '2023-01-15', '2023-01-25'),
       ('66666666', '222222222222', '2022-03-01', '2022-06-01'),
       ('55555555', '999999999999', '2018-10-01', '2019-06-01'),
       ('44444444', '123456789111', '2022-03-01', '2023-03-01');

insert into piece_orders(id_piece, id_customer, registration_date, delivery_date, number)
values (2, '111111111111', '2023-01-18', '2023-01-25', 8),
       (1, '222222222222', '2022-11-08', '2022-11-10', 3),
       (8, '999999999999', '2020-10-10', '2020-10-25', 1),
       (7, '000111222222', '2023-01-05', '2023-01-14', 2),
       (4, '222222222222', '2018-07-10', '2018-07-13', 4);
