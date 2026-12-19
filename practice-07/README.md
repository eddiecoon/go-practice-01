# Практическая работа № 7. PostgreSQL и GORM

Курс «Бэкенд-разработка на языке Go».

[← К списку практик](../README.md)

## Окружение

- Операционная система: Windows.
- Docker Desktop (WSL 2) и Docker Compose.
- PostgreSQL 17 и консольный клиент `psql`.
- Редактор: Visual Studio Code.

## Запуск

Примеры запуска:

```powershell
go run ./practice-07/cmd/task-db projects
go run ./practice-07/cmd/task-db list
go run ./practice-07/cmd/task-db get 2
go run ./practice-07/cmd/task-db create 1 "Изучить GORM" 2
go run ./practice-07/cmd/task-db by-project 1
```

## Тестирование

```powershell
gofmt -w ./practice-07/cmd/task-db
go test -v ./practice-07/cmd/task-db
go vet ./practice-07/cmd/task-db
```

## Что осталось сделать

Обязательные задания выполнены.
