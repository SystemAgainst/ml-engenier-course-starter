BEGIN;

INSERT INTO public.customers (id, name, email, city, is_active)
SELECT gen_random_uuid(), name, email, city, is_active
FROM (VALUES
    ('Анна Иванова',     'anna@example.com',    'Москва',          true),
    ('Иван Петров',      'ivan@example.com',    'Казань',          true),
    ('Мария Смирнова',   'maria@example.com',   'Санкт-Петербург', false),
    ('Алексей Соколов',  'alexey@example.com',  'Новосибирск',     true),
    ('Ольга Кузнецова',  'olga@example.com',    'Москва',          true),
    ('Дмитрий Попов',    'dmitry@example.com',  'Екатеринбург',    false),
    ('Елена Волкова',    'elena@example.com',   'Казань',          true),
    ('Сергей Морозов',   'sergey@example.com',  'Самара',          false),
    ('Наталья Орлова',   'natalia@example.com', 'Омск',            true),
    ('Павел Васильев',   'pavel@example.com',   'Краснодар',       true)
) AS data(name, email, city, is_active);

INSERT INTO public.products
    (id, title, category, price, product_quantity)
SELECT gen_random_uuid(), title, category, price, product_quantity
FROM (VALUES
    ('Ноутбук',            'Электроника', 74990.00,  8),
    ('Смартфон',           'Электроника', 29990.00, 15),
    ('Наушники',           'Электроника',  3490.50, 30),
    ('Клавиатура',         'Электроника',  2499.99, 20),
    ('Мышь',               'Электроника',   990.00,  0),
    ('Книга по Python',    'Книги',        1590.00, 12),
    ('Книга по SQL',       'Книги',        1290.00, 18),
    ('Блокнот',            'Канцелярия',    249.90, 50),
    ('Ручка',              'Канцелярия',     59.50, 100),
    ('Рюкзак',             'Аксессуары',   3990.00,  7),
    ('Зонт',               'Аксессуары',   1190.00,  0),
    ('Кружка',             'Дом',           499.00, 25),
    ('Настольная лампа',   'Дом',          2190.00, 10),
    ('Коврик для йоги',    'Спорт',        1490.00, 14),
    ('Гантель 5 кг',       'Спорт',        1890.00,  6)
) AS data(title, category, price, product_quantity);

COMMIT;