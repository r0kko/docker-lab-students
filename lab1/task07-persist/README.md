# Сохранение базы MySQL после пересоздания контейнера

## Создание базы

В контейнере из задания 6 создадим базу `testdb` и проверим её наличие командой `SHOW DATABASES`.

```text
mysql> CREATE DATABASE testdb;

Перед удалением
da024b7ce77e running mysql:8.0 mysql-data -> /var/lib/mysql
```

## Удаление и повторный запуск

Остановим контейнер через `docker stop` и удалим его через `docker rm`. Проверим имя в `docker ps -a`. Список пуст, а `docker volume inspect mysql-data` по-прежнему возвращает сведения о томе.

```text
$ docker ps -a (фильтр по имени)
NAMES     STATUS
```

Создадим контейнер из того же образа `mysql:8.0` и подключим `mysql-data`. Сравним ID, чтобы убедиться, что контейнер новый.

```text
После пересоздания
980c737dab59 running mysql:8.0 mysql-data -> /var/lib/mysql
```

## Проверка данных

```text
mysql> SHOW DATABASES;
+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| sys                |
| testdb             |
+--------------------+
```

Повторим `SHOW DATABASES`. В обоих списках есть `testdb`. Файлы базы хранятся в томе, подключённом к `/var/lib/mysql`.

Найдём поле `Mountpoint` в выводе `docker volume inspect mysql-data`. Путь `/var/lib/docker/volumes/mysql-data/_data` относится к виртуальной машине Linux в Docker Desktop.

<div><hr></div>

# Задание 7. Данные переживают контейнер

**Что делаем:** создаём базу в MySQL, **удаляем контейнер**, запускаем
новый — и проверяем, что база на месте.

## Шаг 1. Создайте базу данных

Подключитесь к MySQL внутри контейнера (пароль — `secret`):

```bash
docker exec -it mysql-container mysql -uroot -p
```

Внутри MySQL:

```sql
CREATE DATABASE testdb;
SHOW DATABASES;
EXIT;
```

## Шаг 2. Удалите контейнер

```bash
docker rm -f mysql-container
docker ps -a
```

Контейнера больше нет. Если бы том не был подключён, данные пропали бы
вместе с ним.

## Шаг 3. Запустите новый контейнер с тем же томом

```bash
docker run -d \
  --name mysql-container \
  -e MYSQL_ROOT_PASSWORD=secret \
  -v mysql-data:/var/lib/mysql \
  mysql:5.7
```

## Шаг 4. Проверьте, что база сохранилась

```bash
docker exec -it mysql-container mysql -uroot -p
```

```sql
SHOW DATABASES;
```

`testdb` на месте, хотя контейнер — совершенно новый.

## Результат

**В отчёт:** вывод `SHOW DATABASES` после пересоздания контейнера
и ответ на вопрос: где физически лежат данные (подсказка:
`docker volume inspect mysql-data`)?
