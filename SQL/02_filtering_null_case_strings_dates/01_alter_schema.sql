BEGIN;

UPDATE public.customers AS c
SET
	phone = new_values.phone,
	birth_date = new_values.birth_date
FROM (
	VALUES
		('anna@example.com',    '+7 (916) 123-45-67', DATE '1995-03-14'),
        ('ivan@example.com',    NULL,                DATE '1990-07-22'),
        ('maria@example.com',   '+7 921 555-10-20',   NULL),
        ('alexey@example.com',  '89131234567',        DATE '1988-11-05'),
        ('olga@example.com',    NULL,                NULL),
        ('dmitry@example.com',  '+7-912-444-55-66',   DATE '1985-01-30'),
        ('elena@example.com',   '8 (917) 222-33-44',  DATE '1998-06-18'),
        ('sergey@example.com',  NULL,                DATE '1992-12-09'),
        ('natalia@example.com', '+7 913 777 88 99',   NULL),
        ('pavel@example.com',   NULL,                DATE '2000-09-01')
) AS new_values(email, phone, birth_date)
WHERE c.email = new_values.email;

UPDATE public.products AS p
SET
    discount_percent = data.discount_percent,
	brand = data.brand
FROM (
	VALUES
		('Ноутбук',           10.00, 'Lenovo'),
        ('Смартфон',           5.00, 'Samsung'),
        ('Наушники',          15.00, 'Logitech'),
        ('Клавиатура',         0.00, 'LOGITECH'),
        ('Мышь',             20.00, 'logitech'),
        ('Книга по Python',    0.00, NULL),
        ('Книга по SQL',      10.00, NULL),
        ('Блокнот',            0.00, 'BRAUBERG'),
        ('Ручка',              5.00, 'Brauberg'),
        ('Рюкзак',           15.00, 'Xiaomi'),
        ('Зонт',              0.00, NULL),
        ('Кружка',            0.00, NULL),
        ('Настольная лампа',  10.00, 'xiaomi'),
        ('Коврик для йоги',   25.00, 'Demix'),
        ('Гантель 5 кг',       0.00, 'DEMIX')
) AS data(title, discount_percent, brand)
WHERE p.title = data.title;

COMMIT;