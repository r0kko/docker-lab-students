# Подготовка проекта Flask и PostgreSQL

## Настройка Compose

Указываем PostgreSQL `postgres:13` и адрес приложения `127.0.0.1:5001`. Flask подключается к базе по имени сервиса `db`. Параметр входа передаём через переменную окружения `POSTGRES_PASSWORD`.

```text
services:
  web:
    build: .
    ports:
      - "127.0.0.1:5001:5001"
    environment:
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD:?Set POSTGRES_PASSWORD}
    depends_on:
      - db

  db:
    image: postgres:13
    environment:
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD:?Set POSTGRES_PASSWORD}
      POSTGRES_DB: mydb
    volumes:
      - pgdata:/var/lib/postgresql/data
      - ./init.sql:/docker-entrypoint-initdb.d/init.sql:ro

volumes:
  pgdata:
```

## Проверка начальных данных

Смотрим `init.sql`. При первом запуске пустого тома таблица `users` получает три записи. Проверяем конфигурацию командой `docker compose config -q`.
<div><hr></div>

# Задание 4. Файлы проекта: Flask + PostgreSQL

**Что делаем:** готовим многоконтейнерное приложение — веб-сервис на Flask,
который читает список пользователей из PostgreSQL.

**Зачем:** приложения почти никогда не живут одним контейнером.
Здесь — связка «приложение + база», в следующем задании поднимем её
одной командой через Compose.

## Файлы в этой папке

- `app.py` — веб-приложение. ВПИШИТЕ пропуск: имя хоста базы данных
  (подсказка: в Compose сервисы видят друг друга по имени сервиса,
  как в задании 9 первой лабораторной);
- `requirements.txt` — зависимости Python;
- `init.sql` — скрипт, который PostgreSQL выполнит при первом запуске
  (создаст таблицу и наполнит её);
- `Dockerfile` — рецепт образа приложения (готовый);
- `docker-compose.yml` — описание стека. ВПИШИТЕ три пропуска:
  образ PostgreSQL (версия 13), порт приложения (смотрите `app.run`
  в `app.py`) и пароль базы.

## Шаг 1. Заполните пропуски

Откройте `app.py` и `docker-compose.yml`, впишите значения вместо `____`.

## Шаг 2. Изучите init.sql

```bash
cat init.sql
```

Ответьте письменно: что будет в таблице `users` после первого запуска?

## Результат

**В отчёт:** заполненный `docker-compose.yml`.

> Запускать пока не надо — этим займёмся в следующем задании.
