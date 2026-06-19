CREATE TABLE cities (
    id INT PRIMARY KEY,
    name VARCHAR(20),
    population VARCHAR(100)
);
CREATE TABLE buses (
    id INT PRIMARY KEY,
    number VARCHAR(10) NOT NULL UNIQUE,
    model VARCHAR(100),
    year INT,
    passenger_capacity INT,
    class VARCHAR(20),
    route_number VARCHAR(20),
    city_id INT,
    FOREIGN KEY (city_id) REFERENCES cities (id)
);
CREATE TABLE taxi (
    id INT PRIMARY KEY,
    number VARCHAR(20) NOT NULL UNIQUE,
    model VARCHAR(100),
    color VARCHAR(30),
    driver_id INT,
    have_child_seat VARCHAR(20),
    category VARCHAR(20),
    city_id INT,
    FOREIGN KEY (city_id) REFERENCES cities (id)
);
CREATE TABLE trains (
 id INT PRIMARY KEY,
 number VARCHAR(20) UNIQUE NOT NULL,
 model VARCHAR(50),
 type VARCHAR(30),
 number_seats INT,
 has_wifi VARCHAR(20),
 has_restaurant VARCHAR(20),
 city_id INT,
 FOREIGN KEY (city_id) REFERENCES cities (id)
);
CREATE TABLE scooters (
 id INT PRIMARY KEY,
 model VARCHAR(50),
 max_speed INT,
 qr_code VARCHAR(100),
 price_per_min DECIMAL(6,2),
 city_id INT,
 FOREIGN KEY (city_id) REFERENCES cities (id)
);
CREATE TABLE bicycles (
 id INT PRIMARY KEY,
 model VARCHAR(50),
 price_per_hour DECIMAL(6,2),
 station_id INT,
 city_id INT,
 FOREIGN KEY (city_id) REFERENCES cities (id)
);
CREATE TABLE carsharing_cars (
 id INT PRIMARY KEY,
 number VARCHAR(10) UNIQUE NOT NULL,
 model VARCHAR(100),
 year INT,
 fuel_type VARCHAR(20),
 price_per_kilometer DECIMAL(6,2),
 city_id INT,
 FOREIGN KEY (city_id) REFERENCES cities (id)
);
CREATE TABLE users (
id INT PRIMARY KEY,
phone_number VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(150),
email VARCHAR(100),
registration_date date,
city_id INT,
FOREIGN KEY (city_id) REFERENCES cities (id)
);
CREATE TABLE payment_cards (
    id SERIAL PRIMARY KEY,
    user_id INT,
    card_number VARCHAR(19),
    expiry_month INT,
    expiry_year INT,
    is_active DATE,
    FOREIGN KEY (user_id) REFERENCES users (id)
);
CREATE TABLE trips (
    id INT PRIMARY KEY,
    user_id INT,
    transport_type VARCHAR(20),
    start_address TEXT,
    end_address TEXT,
    trip_date DATE,
    price DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES users (id)
);
INSERT INTO trips (id, user_id, transport_type, start_address, end_address, trip_date, price) VALUES (1, 1, 'такси', 'г. Тверь, ул. Озерная, 4', 'г. Тверь, ул. Советская, 12', '2026-02-21', 250.00), (2, 1, 'автобус', 'г. Тверь, ул. Можайского, 9', 'г. Тверь, ул. Ленина, 1', '2026-02-19', 35.00);
INSERT INTO payment_cards (user_id, card_number, expiry_month, expiry_year) VALUES (1, '0000000000000000', 12, 2028);
INSERT INTO buses (id, number, model, year, passenger_capacity, class, route_number, city_id) VALUES (1, 'А001АА', 'ЛиАЗ-5292', 2021, 110, 'Комфорт', '12', 1), (2, 'А002АВ', 'МАЗ-203', 2022, 120, 'Стандарт', '23', 2), (3, 'А003АС', 'НефАЗ-5299', 2020, 115, 'Комфорт', '4', 5), (4, 'А004АК', 'Volgabus-5270', 2023, 105, 'Премиум', '101', 8), (5, 'А005АЕ', 'ПАЗ-3204', 2019, 52, 'Стандарт', '45', 3);
INSERT INTO trains (id, number, model, type, number_of_seats, has_wifi, has_restaurant, city_id) VALUES (1, '001А', 'ЭД4М', 'Электричка', 110, 'Да', 'Нет', 5), (2, '002Л', 'Ласточка', 'Скоростной', 220, 'Да', 'Да', 7), (3, '003С', 'Сапсан', 'Высокоскоростной', 300, 'Да', 'Да', 2), (4, '004У', 'Урал', 'Пассажирский', 180, 'Нет', 'Нет', 4), (5, '005П', 'Финист', 'Электричка', 130, 'Да', 'Нет', 1);
INSERT INTO taxi (id, number, model, color, driver_id, have_child_seat, category, city_id) VALUES (1, 'Т001ТТ', 'Hyundai Solaris', 'Белый', 101, 'Нет', 'Эконом', 5), (2, 'Т002ТТ', 'Kia Rio', 'Серебристый', 102, 'Да', 'Комфорт', 2), (3, 'Т003ТТ', 'Toyota Camry', 'Черный', 103, 'Да', 'Бизнес', 5), (4, 'Т004ТТ', 'Skoda Octavia', 'Синий', 104, 'Нет', 'Эконом', 7), (5, 'Т005ТТ', 'Mercedes E-Class', 'Черный', 105, 'Да', 'Премиум', 15);
INSERT INTO scooters (id, model, max_speed, qr_code, price_per_min, city_id) VALUES (101, 'Ninebot Max', 25, 'QR1234567890', 5.50, 4), (102, 'Kugoo G2', 30, 'QR1234567891', 6.00, 2), (103, 'Xiaomi Pro 2', 25, 'QR1234567892', 5.00, 7), (104, 'Razor E300', 24, 'QR1234567893', 4.50, 1), (105, 'Segway ES4', 28, 'QR1234567894', 6.50, 6);
INSERT INTO carsharing_cars (id, number, model, year, fuel_type, price_per_kilometer, city_id) VALUES (201, 'К001КК', 'Kia Rio X', 2022, 'Бензин', 9.50, 4), (202, 'К002КК', 'Hyundai Creta', 2023, 'Бензин', 10.50, 3), (203, 'К003КК', 'Renault Kaptur', 2021, 'Бензин', 9.00, 2), (204, 'К004КК', 'Volkswagen Polo', 2022, 'Бензин', 8.50, 7), (205, 'К005КК', 'Chery Tiggo', 2023, 'Гибрид', 12.00, 8);
INSERT INTO bicycles (id, model, price_per_hour, station_id, city_id) VALUES (501, 'Stels Navigator', 150.00, 1, 7), (502, 'Forward Derby', 120.00, 1, 5), (503, 'GT Avalanche', 200.00, 2, 3), (504, 'Trek FX 3', 250.00, 3, 9), (505, 'Author Cobra', 180.00, 2, 4);
INSERT INTO users (id, phone_number, full_name, email, registration_date, city_id) VALUES (1001, '+79123456789', 'Иванов Иван Иванович', 'ivanov@mail.ru', '2023-01-15', 5), (1002, '+79234567890', 'Петров Петр Петрович', 'petrov@yandex.ru', '2023-02-20', 6), (1003, '+79345678901', 'Сидорова Анна Сергеевна', 'sidorova@bk.ru', '2023-03-10', 9), (1004, '+79456789012', 'Козлов Дмитрий Алексеевич', 'kozlov@gmail.com', '2023-04-05', 13), (1005, '+79567890123', 'Соколова Елена Владимировна', 'sokolova@mail.ru', '2023-05-18', 5);
INSERT INTO cities (id, name, population) VALUES (1, 'Москва', 12506.000), (2, 'Санкт-Петербург', 5608.910), (3, 'Новосибирск', 1710.440), (4, 'Екатеринбург', 1540.000), (5, 'Казань', 1302.070), (6, 'Нижний Новгород', 1249.590), (7, 'Челябинск', 1248.010), (8, 'Красноярск', 1181.270), (9, 'Омск', 1181.100), (10, 'Самара', 1153.400), (11, 'Уфа', 1149.690), (12, 'Воронеж', 1087.730), (13, 'Пермь', 1087.440), (14, 'Ростов-на-Дону', 1074.482), (15, 'Краснодар', 1022.480), (16, 'Волгоград', 991.693), (17, 'Тюмень', 933.297), (18, 'Саратов', 837.212), (19, 'Тольятти', 702.879), (20, 'Ижевск', 653.118), (21, 'Иркутск', 649.403), (22, 'Хабаровск', 645.332), (23, 'Барнаул', 642.827), (24, 'Ульяновск', 622.797), (25, 'Ярославль', 613.635), (26, 'Томск', 613.376), (27, 'Владивосток', 610.078), (28, 'Махачкала', 603.284), (29, 'Кемерово', 571.137), (30, 'Оренбург', 570.323), (31, 'Новокузнецк', 546.870), (32, 'Астрахань', 534.947), (33, 'Киров', 520.957), (34, 'Пенза', 520.534), (35, 'Рязань', 520.173), (36, 'Чебоксары', 518.153), (37, 'Набережные Челны', 509.870);
SELECT * FROM cities;