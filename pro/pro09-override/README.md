# Общая конфигурация Compose для dev и prod

## Общая база

Вынесем PostgreSQL и зависимости `web` в `docker-compose.yml`. Пароль зададим в локальном `.env`, исключённом из Git. Для prod там же укажем `WEB_IMAGE` с тегом образа.

## Dev

Запустим `docker compose up`. Compose подключит файл переопределения с `FLASK_DEBUG` и привязкой `app.py` с хоста. Изменим заголовок и запросим страницу. В ответе увидим `Users PRO09 DEV`. ID контейнера и образа останутся прежними.

## Prod

Передадим оба файла через `-f`. По выводу `docker compose config` проверим, что `pull_policy` и `restart` равны `always`, лимиты составляют 0,5 CPU и 128 МиБ. Образ загружается из реестра. В prod нет debug и привязки исходного кода.

```text
docker compose -f docker-compose.yml -f docker-compose.prod.yml up -d
docker compose -f docker-compose.yml -f docker-compose.prod.yml config
```

В `results.txt` приведём обе конфигурации целиком. С флагом `--no-env-resolution` оставим ссылку на `.env`, а с `--no-path-resolution` сохраним относительные пути.

## Как объединяются файлы

Compose читает файлы по порядку. Если повторно зададим скаляр, сработает последнее значение. Словари объединяются по ключам. Для томов ключом служит путь внутри контейнера. Относительные пути отсчитываются от первого файла.

<div><hr></div>

# Pro 9. Compose override: dev и prod

**Цель:** одна кодовая база — два окружения, без копипасты compose-файла.

## Задача

Для стека из lab2 (или pro03) сделайте:

1. `docker-compose.yml` — общая база (то, что одинаково везде).
2. `docker-compose.override.yml` — dev-окружение: код приложения
   смонтирован томом внутрь контейнера (правки видны без пересборки),
   включён debug, порт приложения наружу.
3. `docker-compose.prod.yml` — prod: образ тянется из реестра
   (не build), `restart: always`, лимиты ресурсов из pro06, секреты
   только через env-файл, который НЕ коммитится.
4. Команды запуска: dev — просто `docker compose up`; prod —
   `docker compose -f docker-compose.yml -f docker-compose.prod.yml up -d`.

## Критерий приёмки

Обе конфигурации поднимаются; в dev правка `app.py` видна без пересборки,
в prod — `docker compose config` показывает итоговый объединённый файл.
Ответ: как именно compose объединяет несколько файлов (что перекрывает
что)?
