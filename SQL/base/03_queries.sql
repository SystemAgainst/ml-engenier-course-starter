-- 1. Товары в наличии дороже 2000.
-- Считаем активными товары с положительным остатком,
-- поскольку отдельного поля is_active у products нет.

SELECT *
	FROM products
	WHERE price > 2500.00 AND products.product_quantity > 0;

--- 2. найди клиентов из двух выбранных городов (Москва)
SELECT name, city
	FROM customers
	WHERE city IN ('Москва', 'Краснодар')
	ORDER BY city, name;

--- 3. отсортируй товары по цене и оставь пять самых дорогих
SELECT title, price
	FROM products
	ORDER BY price DESC
	LIMIT 5;

--- 4. обнови остаток нескольких товаров и деактивируй одного клиента
--- два запроса на update: для товаров и для пользователя
UPDATE customers
	SET is_active = FALSE
	WHERE email IN ('alexey@example.com');

UPDATE products
	SET product_quantity = product_quantity - 1
	WHERE title IN ('Гантель 5 кг');

--- создать тестовую строку
INSERT INTO customers (id, name, email, city, is_active)
VALUES (gen_random_uuid(), 'Тестовый Клиент', 'test@mail.ru', 'Москва', TRUE);

--- удалить тестовую строку
DELETE FROM customers
WHERE email in ('test@mail.ru');

--- проверка всех ограничений 
-- 1. customers_pkey: существующий id, новый email.
-- INSERT INTO customers (id, name, email, city, is_active)
-- SELECT id, name, 'pk-check@example.com', city, is_active
-- FROM customers
-- LIMIT 1;
--- Detail: Key (id)=(319f0297-8c08-493f-ae79-368bd7e9fdb1) already exists.

-- 2. customers_email_unique: новый id, существующий email.
-- INSERT INTO customers (id, name, email, city, is_active)
-- SELECT gen_random_uuid(), name, email, city, is_active
-- FROM customers
-- ORDER BY city
-- LIMIT 1;
--- Detail: Key (email)=(dmitry@example.com) already exists.

-- 3. customers_email_contains_at: email без @.
-- UPDATE customers
-- SET email = 'invalid-email'
-- WHERE email in ('anna@example.com');
------
-- ERROR:  new row for relation "customers" violates check constraint "customers_email_contains_at"
-- Failing row contains (319f0297-8c08-493f-ae79-368bd7e9fdb1, Анна Иванова, invalid-email, Москва, t, 2026-11-30 04:54:16.948434+10). 
-- SQL state: 23514
-- Detail: Failing row contains (319f0297-8c08-493f-ae79-368bd7e9fdb1, Анна Иванова, invalid-email, Москва, t, 2026-11-30 04:54:16.948434+10).

-- 4. customers_name_not_blank: имя из пробелов.
-- UPDATE customers 
-- SET name = '   '
-- WHERE email in ('anna@example.com');
--- ERROR:  new row for relation "customers" violates check constraint "customers_name_not_blank"

-- 5. products_pkey: существующий id.
-- INSERT INTO products (id, title, category, price, product_quantity)
-- SELECT id, title, category, price, product_quantity
-- FROM products
-- ORDER BY title
-- LIMIT 1;
--- ERROR:  duplicate key value violates unique constraint "products_pkey"

-- 6. products_price_nonnegative: отрицательная цена.
-- UPDATE products
-- SET price = -1000
-- WHERE title = 'Ноутбук';
--- ERROR:  new row for relation "products" violates check constraint "products_price_nonnegative"

-- 7. products_title_not_blank: пустое название.
-- UPDATE products
-- SET title = ' '
-- WHERE title = 'Ноутбук';
--- ERROR:  new row for relation "products" violates check constraint "products_title_not_blank"

--- 8. check NOT NULL
-- UPDATE customers
-- SET name = NULL
-- WHERE email = 'anna@example.com';
-- ERROR:  null value in column "name" of relation "customers" violates not-null constraint