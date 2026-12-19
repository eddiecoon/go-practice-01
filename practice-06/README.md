# Практическая работа № 6. PostgreSQL и SQL

Курс «Бэкенд-разработка на языке Go».

[← К списку практик](../README.md)

## Окружение

- Операционная система: Windows.
- Docker Desktop (WSL 2) и Docker Compose.
- PostgreSQL 17 и консольный клиент `psql`.
- Редактор: Visual Studio Code.

## Запуск программы

```powershell
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U student -d tasks_lab -f /work/sql/01_schema.sql
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U student -d tasks_lab -f /work/sql/02_seed.sql
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U student -d tasks_lab -f /work/sql/03_select.sql
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U student -d tasks_lab -f /work/sql/04_mutations.sql
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U student -d tasks_lab -f /work/sql/05_verify.sql
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U student -d tasks_lab -f /work/sql/06_assert_constraints.sql
```

## Результаты проверок

После выполнения `04_mutations.sql` в базе ожидаются 2 проекта и 4 задачи:

|  ID | Задача             | Проект           | Статус | Приоритет |
| --: | ------------------ | ---------------- | ------ | --------: |
|   1 | Изучить Go         | Учебный бэкенд   | done   |         2 |
|   2 | Написать API       | Учебный бэкенд   | new    |         2 |
|   4 | Настроить Flutter  | Мобильный клиент | done   |         2 |
|   5 | Протестировать API | Мобильный клиент | new    |         1 |

Ожидаемое сообщение скрипта `05_verify.sql`:

```text
NOTICE: OK: 2 проекта, 4 задачи, JOIN, INSERT, UPDATE, DELETE
```

В `06_assert_constraints.sql` проверяются следующие некорректные действия:

| Действие                                      | Ожидаемое ограничение |
| --------------------------------------------- | --------------------- |
| Добавление задачи с несуществующим ID проекта | `FOREIGN KEY`         |
| Добавление задачи с приоритетом 9             | `CHECK`               |
| Создание проекта с названием из пробелов      | `CHECK`               |
| Удаление проекта с задачами                   | `ON DELETE RESTRICT`  |
| Повторное добавление названия проекта         | `UNIQUE`              |

Ожидаемое итоговое сообщение: `NOTICE: OK: все 5 ограничений работают`. После тестов количество записей остаётся прежним.

## Самостоятельная часть

```powershell
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U student -d tasks_lab -f /work/extra/01_task.sql
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U student -d tasks_lab -f /work/extra/02_task.sql
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U student -d tasks_lab -f /work/extra/03_task.sql
docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U student -d tasks_lab -f /work/extra/04_task.sql
```

Результаты:

- `01_task.sql` — задача «Написать API» с приоритетом 2.
- `02_task.sql` — по две задачи в каждом из двух проектов.
- `03_task.sql` — новый проект «Аналитика», количество задач равно 0.
- `04_task.sql` — приоритет задачи с ID 2 изменяется на 3; число задач до транзакции, во время неё и после отката равно 4, 5 и 4 соответственно.

Чтобы вернуть базу к проверочному состоянию после самостоятельной части, нужно повторно выполнить скрипты `02_seed.sql`, `03_select.sql`, `04_mutations.sql`, `05_verify.sql` и `06_assert_constraints.sql`.

## Что осталось сделать

Обязательные задания выполнены.
