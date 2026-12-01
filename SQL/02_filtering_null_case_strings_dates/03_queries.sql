--- найти все строки products с пропущенными значениями и посчитать их по каждому полю
SELECT *
FROM products
WHERE  
	brand is NULL or brand = ''
ORDER BY title;

--- посчитать пустые строку products по каждому полю
SELECT COUNT(*) AS empty_brands_count
FROM products
WHERE
	brand is NULL or brand = '';

--- найти все строки customers с пропущенными значениями
SELECT * 
FROM customers
WHERE
	phone is NULL or phone = ''
	OR
	birth_date is NULL
ORDER BY name;

--- посчитать пустые значения по каждому полю
SELECT 
	COUNT(*) FILTER (WHERE phone IS NULL OR phone = '') AS empty_phones_count,
	COUNT(*) FILTER (WHERE birth_date IS NULL) AS empty_birth_dates_count
FROM customers;

--- нормализовать email через строковые функции
SELECT 
	email,
	LOWER(TRIM(email)) AS normalized_email
FROM customers;

--- нормализовать город через строковые функции
SELECT
	city,
	INITCAP(TRIM(city)) AS normalized_city
FROM customers;

--- нормализовать бренд через строковые функции
SELECT
	brand,
	LOWER(TRIM(brand)) AS normalized_city
FROM products;

--- вывести итоговую цену с учётом скидки и не допустить отрицательного результата
--- через GREATEST(..., 0) — выбирает большее из рассчитанной цены и нуля, поэтому отрицательная цена превратится в 0)
SELECT
	title, price, discount_percent,
	GREATEST(ROUND(price * (1 - discount_percent / 100), 2)) AS final_price
FROM products;

--- вывести итоговую цену с учётом скидки и не допустить отрицательного результата
--- через CASE-WHEN-THEN-ELSE-END
SELECT
    title, price, discount_percent,
	CASE
		WHEN price * (1 - (discount_percent / 100)) < 0 THEN 0
		ELSE ROUND(price * (1 - (discount_percent / 100)), 2)
	END AS final_price
FROM products;

--- через CASE разделить товары на три ценовых сегмента
SELECT
	title, price,
	CASE
		WHEN price <= 1500 THEN 'low_cost'
		WHEN price <= 10000 THEN 'middle_cost'
		WHEN price > 10000 THEN 'luxury'
	END AS price_segment
FROM products;

--- через CASE выделить новых и старых клиентов по дате регистрации
SELECT 
	name, created_at,
	CASE
		WHEN created_at >= 	CURRENT_TIMESTAMP - INTERVAL '30 days' 
			THEN 'new client'
		ELSE 'old client'
	END AS customer_segment
FROM customers;

--- посчитать возраст клиента на текущую дату, не подставляя выдуманное значение вместо NULL
-- AGE вычисляет возраст с учётом месяцев и дней, 
-- EXTRACT(YEAR FROM ...) извлекает полные годы
-- ::integer приводит результат к целому числу (опционально к EXTRACT(YEAR FROM AGE (CURRENT_DATE, birth_date))::integer)
SELECT
	name, birth_date,
	EXTRACT(YEAR FROM AGE (CURRENT_DATE, birth_date)) AS customer_age
FROM customers
WHERE birth_date IS NOT NULL;

--- отобрать товары, созданные за последние тридцать дней
SELECT
	title, created_at
FROM products
WHERE
	created_at >= CURRENT_TIMESTAMP - INTERVAL '30 days';

--- Отобрать клиентов с днём рождения в текущем месяце
SELECT 
	name, birth_date
FROM customers
WHERE 
	EXTRACT(MONTH FROM birth_date) = EXTRACT(MONTH FROM CURRENT_DATE);

--- сравнить результаты NOT IN и NOT EXISTS на данных с NULL и объяснить различие
-- NOT IN может “сломаться” из-за NULL внутри списка, а NOT EXISTS обычно ведёт себя ожидаемо.

-- Вариант 1 — NOT IN
SELECT 
	title, 
	brand
FROM products
WHERE brand NOT IN (
	SELECT brand
	FROM products
	WHERE discount_percent > 10
);
-- Проблема: если подзапрос вернёт хотя бы один NULL, то сравнение становится неопределённым.
-- значение NULL не дает TRUE, оно дает UNKNOWN.
-- В WHERE остаются только строки, где условие равно TRUE. Поэтому из-за NULL результат может стать пустым или неожиданным.

-- Вариант 2 — NOT EXISTS
SELECT
	p1.title,
	p1.brand
FROM products AS p1
WHERE NOT EXISTS (
	SELECT 1
	FROM products AS p2
	WHERE p2.discount_percent > 10
		AND p2.brand = p1.brand
);
-- NULL здесь не ломает весь запрос, потому что сравнение идёт построчно:
-- безопаснее, потому что проверяет существование совпадающих строк

-- Вариант 3 (так себе) - NULL, чтобы NOT IN работал безопаснее
SELECT
    title,
    brand
FROM public.products
WHERE brand NOT IN (
    SELECT brand
    FROM public.products
    WHERE discount_percent > 10
      AND brand IS NOT NULL
);