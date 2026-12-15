-- Создаём таблицы --

--категории услуг--
CREATE TABLE service_categories (
    sc_id          SERIAL PRIMARY KEY,
    category_name  VARCHAR(100) NOT NULL,
    description    TEXT
);

--клиенты--
CREATE TABLE clients (
    client_id      SERIAL PRIMARY KEY,
    name_client    VARCHAR(100) NOT NULL,
    phone          VARCHAR(20),
    email          VARCHAR(100),
    birthd_date    DATE,
    notes          TEXT
);

--услуги(прайс)--
CREATE TABLE service (
    services_id    SERIAL PRIMARY KEY,
    category_id    INTEGER NOT NULL REFERENCES service_categories(sc_id),
    service_name   VARCHAR(100) NOT NULL,
    price          NUMERIC(10, 2) NOT NULL,
    duration_min   INTEGER NOT NULL
);

--мастера--
CREATE TABLE masters (
    master_id      SERIAL PRIMARY KEY,
    full_name      VARCHAR(100) NOT NULL,
    specialty      VARCHAR(100),
    phone          VARCHAR(20),
    hire_date      DATE NOT NULL
);

--посещение--
CREATE TABLE visits (
    visit_id       SERIAL PRIMARY KEY,
    client_id      INTEGER NOT NULL REFERENCES clients(client_id),
    master_id      INTEGER NOT NULL REFERENCES masters(master_id),
    service_id     INTEGER NOT NULL REFERENCES service(services_id),
    visit_date     TIMESTAMP NOT NULL,
    status         VARCHAR(20) DEFAULT 'запланирован'
);

--материалы--
CREATE TABLE materials (
    material_id    SERIAL PRIMARY KEY,
    material_name  VARCHAR(100) NOT NULL,
    unit           VARCHAR(20),
    price_per_unit NUMERIC(10, 2) NOT NULL
);

-- норма расхода материалов--
CREATE TABLE service_materials (
    service_id     INTEGER NOT NULL REFERENCES service(services_id),
    material_id    INTEGER NOT NULL REFERENCES materials(material_id),
    quantity       NUMERIC(10, 2) NOT NULL,
    PRIMARY KEY (service_id, material_id)
);

-- расход материалов --
CREATE TABLE appointment_materials (
    appointment_material_id SERIAL PRIMARY KEY,
    appointment_id          INTEGER NOT NULL REFERENCES visits(visit_id),
    material_id             INTEGER NOT NULL REFERENCES materials(material_id),
    quantity_used           NUMERIC(10, 2) NOT NULL DEFAULT 1
);

-- Добавляем данные --
INSERT INTO service_categories (category_name, description) VALUES
('Уход за лицом', 'Процедуры для кожи лица'),
('Уход за волосами', 'Стрижки, окрашивания, укладки'),
('Маникюр и педикюр', 'Уход за ногтями и кожей рук/ног');

INSERT INTO service (category_id, service_name, price, duration_min) VALUES
(1, 'Чистка лица', 2500.00, 60),
(2, 'Стрижка женская', 1800.00, 45),
(2, 'Окрашивание', 4500.00, 120),
(3, 'Маникюр классический', 1500.00, 60),
(3, 'Педикюр', 1800.00, 75);

INSERT INTO masters (full_name, specialty, phone, hire_date) VALUES
('Смирнова Елена', 'Косметолог', '+79997778899', '2020-03-01'),
('Кузнецов Дмитрий', 'Парикмахер', '+79990001122', '2019-07-15'),
('Морозова Татьяна', 'Мастер маникюра', '+79993334455', '2021-05-10');

INSERT INTO clients (client_id, name_client, phone, email, birthd_date, notes) VALUES
(1, 'Никитина Екатерина Петровна', '89593103413', NULL, '1994-05-15', NULL),
(2, 'Григорьев Владислав Викторович', '85255341928', 'grigorev.vladislav.viktorovich2@mail.ru', '1999-07-09', NULL),
(3, 'Павлова Анастасия Юрьевна', '88350305641', 'pavlova.anastasiya.yurevna3@inbox.ru', '1990-04-21', NULL),
(4, 'Миронов Сергей Михайлович', '86724238849', 'mironov.sergey.mihaylovich4@inbox.ru', '1995-06-08', 'Любит тишину во время процедур'),
(5, 'Иванов Павел Петрович', '88710122691', 'ivanov.pavel.petrovich5@inbox.ru', '1999-09-09', NULL),
(6, 'Козлов Алексей Андреевич', '80184514627', 'kozlov.aleksey.andreevich6@yandex.ru', '2002-03-17', 'Аллергия на аммиачные краски'),
(7, 'Федорова Полина Игоревна', '84893252880', 'fedorova.polina.igorevna7@bk.ru', '1971-02-12', 'Оплата картой'),
(8, 'Романова Дарья Александровна', '83039117182', 'romanova.darya.aleksandrovna8@bk.ru', '2005-03-09', NULL),
(9, 'Тихонова Вероника Михайловна', '89638346578', 'tihonova.veronika.mihaylovna9@mail.ru', '1984-02-11', 'Предпочитает вечернее время'),
(10, 'Павлов Владислав Олегович', '89839301031', NULL, '1991-02-17', 'Просит одного и того же мастера'),
(11, 'Смирнов Руслан Николаевич', '84738299737', 'smirnov.ruslan.nikolaevich11@mail.ru', '1976-02-22', 'Записывается по телефону'),
(12, 'Кузнецова Светлана Александровна', '85667010651', 'kuznecova.svetlana.aleksandrovna12@mail.ru', '2004-08-05', 'Записывается по телефону'),
(13, 'Тарасова Валерия Олеговна', '82473178108', 'tarasova.valeriya.olegovna13@gmail.com', '1985-03-14', NULL),
(14, 'Андреева Ольга Юрьевна', '87360260647', 'andreeva.olga.yurevna14@inbox.ru', '2001-03-07', 'Оплата картой'),
(15, 'Гаврилова Кристина Андреевна', '83098050097', 'gavrilova.kristina.andreevna15@inbox.ru', '1980-01-31', NULL),
(16, 'Григорьева Екатерина Александровна', '81219136193', 'grigoreva.ekaterina.aleksandrovna16@gmail.com', '1975-07-22', NULL),
(17, 'Попов Андрей Викторович', '89854353462', 'popov.andrey.viktorovich17@yandex.ru', '1999-06-30', 'Аллергия на аммиачные краски'),
(18, 'Иванов Георгий Николаевич', '80799118384', 'ivanov.georgiy.nikolaevich18@yandex.ru', '1974-04-12', 'Оплата картой'),
(19, 'Григорьева Ксения Дмитриевна', '82784980841', NULL, '1978-05-04', 'Аллергия на аммиачные краски'),
(20, 'Чернов Роман Владимирович', '88244935348', 'chernov.roman.vladimirovich20@gmail.com', '1975-11-14', 'Оплата картой'),
(21, 'Баранова Марина Викторовна', '80052427868', 'baranova.marina.viktorovna21@gmail.com', '1979-09-02', 'Приводит дочь на стрижки'),
(22, 'Ефимов Иван Викторович', '89826204505', 'efimov.ivan.viktorovich22@mail.ru', '1976-06-25', NULL),
(23, 'Соколова Елизавета Владимировна', '86923226025', 'sokolova.elizaveta.vladimirovna23@bk.ru', '1985-05-06', NULL),
(24, 'Григорьев Роман Юрьевич', '81607337543', 'grigorev.roman.yurevich24@mail.ru', '1995-06-09', 'Аллергия на аммиачные краски'),
(25, 'Захарова Ксения Юрьевна', '84586850142', 'zaharova.kseniya.yurevna25@yandex.ru', '1972-02-20', 'Записывается по телефону'),
(26, 'Никитин Алексей Сергеевич', '85569816934', 'nikitin.aleksey.sergeevich26@bk.ru', '1970-09-30', NULL),
(27, 'Андреев Руслан Михайлович', '83561595148', 'andreev.ruslan.mihaylovich27@bk.ru', '1990-07-23', 'Оплата картой'),
(28, 'Жукова Наталья Петровна', '88236629946', 'zhukova.natalya.petrovna28@gmail.com', '1989-05-07', 'Записывается по телефону'),
(29, 'Новиков Олег Александрович', '89957773872', 'novikov.oleg.aleksandrovich29@yandex.ru', '2002-11-21', NULL),
(30, 'Петрова Софья Дмитриевна', '85134332003', NULL, '1974-08-14', NULL),
(31, 'Никитин Иван Игоревич', '89367632016', 'nikitin.ivan.igorevich31@inbox.ru', '1999-01-18', 'Просит одного и того же мастера'),
(32, 'Киселев Тимур Сергеевич', '81727889579', 'kiselev.timur.sergeevich32@inbox.ru', '1997-09-15', 'Любит тишину во время процедур'),
(33, 'Кузнецова Наталья Андреевна', '87743487347', 'kuznecova.natalya.andreevna33@yandex.ru', '1985-05-11', 'Приводит дочь на стрижки'),
(34, 'Тихонов Павел Викторович', '88122362316', 'tihonov.pavel.viktorovich34@inbox.ru', '1999-07-02', 'Просит одного и того же мастера'),
(35, 'Ефимов Артем Михайлович', '86690967054', 'efimov.artem.mihaylovich35@bk.ru', '2004-12-24', NULL),
(36, 'Петрова Виктория Андреевна', '89373467065', 'petrova.viktoriya.andreevna36@bk.ru', '1980-08-30', 'Любит тишину во время процедур'),
(37, 'Ефимова Виктория Николаевна', '89806990162', NULL, '1981-01-09', 'Записывается по телефону'),
(38, 'Соколова Марина Сергеевна', '85375564641', 'sokolova.marina.sergeevna38@inbox.ru', '1973-06-08', NULL),
(39, 'Захарова Виктория Владимировна', '81003309232', 'zaharova.viktoriya.vladimirovna39@gmail.com', '1983-08-23', 'Оплата картой'),
(40, 'Павлов Даниил Александрович', '85299124190', NULL, '1994-07-31', NULL),
(41, 'Семенова Валерия Юрьевна', '83193149190', 'semenova.valeriya.yurevna41@bk.ru', '1993-02-17', NULL),
(42, 'Козлова Кристина Викторовна', '85067165726', 'kozlova.kristina.viktorovna42@inbox.ru', '1987-10-26', NULL),
(43, 'Кузнецов Иван Петрович', '87769453147', 'kuznecov.ivan.petrovich43@bk.ru', '1994-06-01', NULL),
(44, 'Григорьев Павел Андреевич', '85273545494', 'grigorev.pavel.andreevich44@inbox.ru', '1982-02-08', NULL),
(45, 'Жукова Елизавета Владимировна', '86783777014', 'zhukova.elizaveta.vladimirovna45@mail.ru', '1989-11-19', 'Приводит дочь на стрижки'),
(46, 'Федоров Сергей Владимирович', '87885685574', 'fedorov.sergey.vladimirovich46@mail.ru', '1977-12-07', 'Приводит дочь на стрижки'),
(47, 'Гаврилова Виктория Петровна', '81823374989', 'gavrilova.viktoriya.petrovna47@gmail.com', '1982-05-08', 'Приводит дочь на стрижки'),
(48, 'Козлова Софья Олеговна', '82408240084', 'kozlova.sofya.olegovna48@mail.ru', '2001-02-28', 'Предпочитает вечернее время'),
(49, 'Макарова Светлана Андреевна', '89477752047', 'makarova.svetlana.andreevna49@gmail.com', '1995-08-03', NULL),
(50, 'Соловьев Егор Андреевич', '80229413186', 'solovev.egor.andreevich50@inbox.ru', '1984-09-13', NULL),
(51, 'Соловьева Виктория Викторовна', '87496499091', NULL, '1983-11-07', 'Оплата картой'),
(52, 'Борисов Евгений Николаевич', '81232812067', 'borisov.evgeniy.nikolaevich52@bk.ru', '1988-01-08', 'Оплата картой'),
(53, 'Попов Роман Андреевич', '84713493618', 'popov.roman.andreevich53@mail.ru', '1987-03-03', 'Предпочитает вечернее время'),
(54, 'Волков Владислав Олегович', '82499471746', NULL, '2002-09-16', NULL),
(55, 'Никитин Павел Сергеевич', '81906594013', NULL, '1971-11-27', 'Оплата картой');

INSERT INTO visits (client_id, master_id, service_id, visit_date, status) VALUES
(1, 1, 1, '2024-10-01 10:00:00', 'завершен'),
(2, 2, 2, '2024-10-01 12:00:00', 'завершен'),
(3, 3, 4, '2024-10-02 11:00:00', 'завершен'),
(4, 1, 1, '2024-10-03 14:00:00', 'завершен'),
(5, 2, 3, '2024-10-05 16:00:00', 'завершен'),
(6, 3, 5, '2024-10-06 10:30:00', 'завершен'),
(7, 2, 2, '2024-10-08 13:00:00', 'отменен'),
(8, 1, 1, '2024-10-10 15:00:00', 'запланирован'),
(9, 3, 4, '2024-10-12 09:30:00', 'запланирован'),
(10, 2, 3, '2024-10-14 17:00:00', 'запланирован');

INSERT INTO materials (material_name, unit, price_per_unit) VALUES
('Очищающий лосьон', 'мл', 150.00),
('Краска для волос', 'г', 200.00),
('Лак для ногтей', 'мл', 300.00),
('Масло для массажа', 'мл', 120.00);

INSERT INTO service_materials (service_id, material_id, quantity) VALUES
(1, 1, 10.0),
(2, 2, 50.0),
(3, 2, 80.0),
(4, 3, 5.0),
(5, 4, 15.0);

INSERT INTO appointment_materials (appointment_id, material_id, quantity_used) VALUES
(1, 1, 15.0),
(2, 2, 50.0),
(3, 3, 5.0),
(4, 1, 10.0),
(5, 4, 20.0),
(6, 4, 15.0),
(8, 1, 12.0),
(9, 3, 8.0);

--Задания--
--1. Выручка за месяц
SELECT
    DATE_TRUNC('month', v.visit_date) AS month,
    SUM(s.price) AS revenue
FROM visits v
JOIN service s ON s.services_id = v.service_id
WHERE v.status = 'завершен'
GROUP BY DATE_TRUNC('month', v.visit_date)
ORDER BY month;


-- 2. Месяц, в котором больше всего дней рождения у клиентов
SELECT
    EXTRACT(MONTH FROM birthd_date) AS birth_month,
    COUNT(*) AS clients_count
FROM clients
GROUP BY EXTRACT(MONTH FROM birthd_date)
ORDER BY clients_count DESC
FETCH FIRST 1 ROW ONLY;

-- 3. Самый используемый материал в работе
SELECT
    m.material_name,
    m.unit,
    SUM(am.quantity_used) AS total_used
FROM appointment_materials am
JOIN materials m ON m.material_id = am.material_id
GROUP BY m.material_name, m.unit
ORDER BY total_used DESC
FETCH FIRST 1 ROW ONLY;

--4. Среднее количество времени на выполнение работы
SELECT AVG(s.duration_min) AS avg_duration_min
FROM visits v
JOIN service s ON s.services_id = v.service_id;

--5. Сколько суммарно принёс каждый клиент
SELECT
    c.client_id,
    c.name_client,
    COALESCE(SUM(s.price), 0) AS total_spent
FROM clients c
LEFT JOIN visits v ON v.client_id = c.client_id AND v.status = 'завершен'
LEFT JOIN service s ON s.services_id = v.service_id
GROUP BY c.client_id, c.name_client
ORDER BY total_spent DESC;

