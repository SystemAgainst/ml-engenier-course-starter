# Запуск

Из корня репозитория, для новой базы PostgreSQL:

```bash
set -e
createdb shop_db
psql -v ON_ERROR_STOP=1 -d shop_db -f SQL/base/01_schema.sql
psql -v ON_ERROR_STOP=1 -d shop_db -f SQL/base/02_seed.sql
psql -v ON_ERROR_STOP=1 -d shop_db -c "ALTER TABLE customers ADD COLUMN phone text, ADD COLUMN birth_date date; ALTER TABLE products ADD COLUMN discount_percent numeric(5,2), ADD COLUMN brand text;"
psql -v ON_ERROR_STOP=1 -d shop_db -c "CREATE TABLE customers_before_cleanup AS SELECT * FROM customers; CREATE TABLE products_before_cleanup AS SELECT * FROM products;"
for file in SQL/02_filtering_null_case_strings_dates/*.sql; do
  psql -v ON_ERROR_STOP=1 -d shop_db -f "$file"
done
```
