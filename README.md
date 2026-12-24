# ServiceMaintenanceAPI

REST API микросервис на языке Go для информирования абонентов о плановых и аварийных работах на сети связи.

## Стек

- Go (стандартный `net/http`, драйвер `pgx/v5`)
- PostgreSQL 16 (`MaintenanceDB`)
- Docker & Docker Compose

## Текущий статус

- [x] Настройка PostgreSQL 16 через Docker Compose с `healthcheck`
- [x] SQL-миграция таблицы `maintenance_notices` (ограничения `CHECK` и индекс)
- [x] Базовый HTTP-сервер с подключением к БД и эндпоинтом `GET /healthz`
- [ ] Доменная логика, валидация и unit-тесты
- [ ] CRUD-эндпоинты и фильтрация активных уведомлений по району
- [ ] Коллекция Postman и тестовая документация