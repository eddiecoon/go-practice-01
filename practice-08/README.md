# Практическая работа № 8. HTTP-сервер на Go

Курс «Бэкенд-разработка на языке Go».

[← К списку практик](../README.md)

## Окружение

- Операционная система: Windows.
- Версия Go: `go version go1.27.2 windows/amd64`.
- Редактор: Visual Studio Code.

## Запуск сервера

Из корня репозитория выполнить:

```powershell
go run ./practice-08/cmd/task-http
```

Запросы выполняются во втором терминале, пока сервер запущен.

## HTTP-маршруты

| Метод | Маршрут   | Назначение                   | Код успеха |
| ----- | --------- | ---------------------------- | ---------: |
| GET   | `/health` | Проверка доступности сервера |        200 |
| GET   | `/tasks`  | Получение списка задач       |        200 |
| POST  | `/tasks`  | Создание задачи              |        201 |

## Примеры HTTP-запросов и ответов

Проверка сервера:

```powershell
curl.exe -i http://localhost:8080/health
```

Ответ `200 OK`:

```json
{ "status": "ok" }
```

Получение списка задач:

```powershell
curl.exe -i http://localhost:8080/tasks
```

После запуска сервера ответ `200 OK` содержит пустой массив `[]`.

Создание задачи:

```powershell
'{"title":"Learn HTTP","priority":2}' | curl.exe -i -H "Content-Type: application/json" --data-binary "@-" http://localhost:8080/tasks
```

Ожидаемый ответ `201 Created` при создании первой задачи:

```json
{ "id": 1, "title": "Learn HTTP", "status": "new", "priority": 2 }
```

Повторный запрос `GET /tasks` возвращает список, содержащий созданную задачу.

## Проверка ошибок

| Сценарий                                     | Код ответа |
| -------------------------------------------- | ---------: |
| Пустое название задачи                       |        400 |
| Приоритет за пределами 1–3                   |        400 |
| Некорректный JSON                            |        400 |
| Неизвестное поле или несколько JSON-объектов |        400 |
| Тело запроса больше 1 МиБ                    |        413 |
| Неверный либо отсутствующий `Content-Type`   |        415 |
| Неподдерживаемый метод `PUT /tasks`          |        405 |
| Несуществующий маршрут                       |        404 |

Пример ошибочного запроса, который не должен добавлять задачу:

```powershell
'{"title":"Test","priority":9}' | curl.exe -i -H "Content-Type: application/json" --data-binary "@-" http://localhost:8080/tasks
```

## Тестирование

```powershell
gofmt -w ./practice-08/cmd/task-http ./practice-08/internal/httpdemo
go test -v ./practice-08/internal/httpdemo
go vet ./practice-08/internal/httpdemo
```

Проверка гонок данных:

```powershell
go test -race ./practice-08/internal/httpdemo
```

## Что осталось сделать

Обязательные задания выполнены.
