--- Это копии значений на момент выполнения. Этот блок выполняй один раз, чтобы сохранить исходный снимок. Повторный запуск сообщит, что таблицы уже существуют.
-- BEGIN;

-- CREATE TABLE public.customers_before_cleanup AS
-- SELECT *
-- FROM public.customers;

-- CREATE TABLE public.products_before_cleanup AS
-- SELECT *
-- FROM public.products;

-- COMMIT;

-- Отрицательная цена:
SELECT id, title, price
FROM public.products
WHERE price < 0;
-- такого нет

-- Скидка вне диапазона от 0 до 100:
SELECT id, title, discount_percent
FROM public.products
WHERE discount_percent < 0
   OR discount_percent > 100;
-- пусто

-- Email с некорректным форматом:
SELECT id, name, email
FROM public.customers
WHERE email IS NULL
   OR email !~ '^[^[:space:]@]+@[^[:space:]@]+[.][^[:space:]@]+$';
-- пусто

--- 3. Предложить исправления и ограничения
-- Цена меньше нуля -> Уточнить правильную цену по источнику -> CHECK (price >= 0)
-- Скидка вне диапазона -> Проверить значение и единицы: например, не перепутали ли проценты с долей -> CHECK (discount_percent BETWEEN 0 AND 100)
-- Неверный email -> Удалить случайные пробелы по краям -> NOT NULL и проверка формата

--- Сравнить значения после очистки
SELECT
    c.id,
    old.email AS email_before,
    c.email AS email_after,
    old.city AS city_before,
    c.city AS city_after
FROM public.customers AS c
JOIN public.customers_before_cleanup AS old
    ON old.id = c.id
WHERE c.email IS DISTINCT FROM old.email
   OR c.city IS DISTINCT FROM old.city;