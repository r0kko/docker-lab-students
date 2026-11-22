# Фоновый контейнер nginx, stop и rm

## Запуск nginx

```text
$ docker run -d --name ipr-lab1-task03-nginx -p 127.0.0.1::80 nginx
```

Запустим nginx в фоне с флагом `-d`. Порт 8080 занят, поэтому предоставим Docker выбор свободного порта на хосте. В нашем запуске порт `80/tcp` контейнера доступен по адресу `127.0.0.1:49696`.

## Проверка до остановки

```text
$ docker ps (фильтр по имени)
NAMES                   IMAGE     STATUS         PORTS
ipr-lab1-task03-nginx   nginx     Up 7 seconds   127.0.0.1:49696->80/tcp

$ curl --noproxy '*' -fsS --connect-timeout 3 --max-time 5 \
    -w '\nHTTP %{http_code}\n' 'http://127.0.0.1:49696/'
<title>Welcome to nginx!</title>
HTTP 200
```

Проверим статус `Up` и запросим страницу nginx. Сверим код ответа и заголовок страницы. Полный HTML сохраним в `results.txt`.

## Остановка и удаление

```text
$ docker stop ipr-lab1-task03-nginx
ipr-lab1-task03-nginx

$ docker ps (фильтр по имени)
NAMES     IMAGE     STATUS    PORTS

$ docker ps -a (фильтр по имени)
NAMES                   IMAGE     STATUS                     PORTS
ipr-lab1-task03-nginx   nginx     Exited (0) 8 seconds ago

$ curl --noproxy '*' -fsS --connect-timeout 3 --max-time 5 \
    -w '\nHTTP %{http_code}\n' 'http://127.0.0.1:49696/'
curl: (7) Failed to connect to 127.0.0.1 port 49696 after 0 ms: Couldn't connect to server

HTTP 000

$ docker rm ipr-lab1-task03-nginx
ipr-lab1-task03-nginx

$ docker ps -a (фильтр по имени)
NAMES     IMAGE     STATUS    PORTS
```

## Чем отличаются stop и rm

Остановим nginx через `docker stop`. В `docker ps -a` останется контейнер с прежним именем, настройками и записываемым слоем. Его можно снова запустить командой `docker start`.

Удалим контейнер через `docker rm`. Теперь он исчезнет и из `docker ps -a` вместе с записываемым слоем. Образ nginx и именованные тома сохранятся.

<div><hr></div>

# Задание 3. Фоновый контейнер, stop и rm

**Что делаем:** запускаем веб-сервер в фоне, учимся останавливать
и удалять контейнеры.

## Шаг 1. Запустите nginx в фоне

```bash
docker run -d --name web -p 8080:80 nginx
```

Разбор флагов:
- `-d` — фоновый режим;
- `--name web` — своё имя (иначе Docker придумает случайное);
- `-p 8080:80` — порт 80 контейнера доступен на порту 8080 машины.

## Шаг 2. Проверьте работу

```bash
docker ps
curl http://localhost:8080
```

В ответе — HTML страницы «Welcome to nginx!».

## Шаг 3. Остановите контейнер

```bash
docker stop web
docker ps
```

Проверьте, что сайт больше не отвечает: `curl http://localhost:8080`.

## Шаг 4. Удалите контейнер

```bash
docker rm web
docker ps -a
```

## Результат

**В отчёт:** вывод `docker ps` до остановки и ответ на вопрос:
чем `docker stop` отличается от `docker rm`? Что останется после stop,
но исчезнет после rm?
