# Запуск

Из корня репозитория, при установленном PostgreSQL:

```bash
createdb shop_db
psql -d shop_db -f SQL/base/01_schema.sql
psql -d shop_db -f SQL/base/02_seed.sql
psql -d shop_db -f SQL/base/03_queries.sql
```

`03_queries.sql` выполняет запросы и изменяет данные.
