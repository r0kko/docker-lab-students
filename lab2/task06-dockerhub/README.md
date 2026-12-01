# Публикация образа Flask в локальный registry

## Публикация и проверка

Выберем разрешённый в задании локальный вариант. Запустим реестр на `127.0.0.1:15000` и отправим в него `myapp-web:latest`. Удалим оба локальных тега. Поднимем приложение через Compose и сравним digest загруженного образа с результатом `docker push`. На странице увидим Alice, Bob и Charlie.

```text
$ docker push 127.0.0.1:15000/myapp-web:latest
The push refers to repository [127.0.0.1:15000/myapp-web]
5026d63abf01: Pushed
44136fa355b3: Pushed
0cd45dda32d5: Pushed
d847ad1879f2: Pushed
cb7cb41cacec: Pushed
e3a35ae06f3b: Pushed
0fdde2cc11e0: Pushed
23c677e0eea5: Pushed
14c9d9d19932: Pushed
56d45b8e1404: Pushed
latest: digest: sha256:33b6651cd01d0895d2ba6dcfaec0fa52e2020a923eb951db85321cc649e7af90 size: 856
```

## Сборка и готовый образ

С `build: .` Compose собирает образ по Dockerfile из текущего каталога. С `image:` укажем готовый образ и тег. В файле переопределения отключим сборку, чтобы проверить загрузку из реестра.

<div><hr></div>

# Задание 6. Образ в Docker Hub

**Что делаем:** публикуем образ нашего веб-приложения в Docker Hub —
публичный реестр образов.

**Зачем:** собранный образ должен жить не только на вашей машине.
Реестр — «полка» для образов (как Artifactory, если проходили, — но
для docker-образов).

## Шаг 1. Аккаунт и вход

1. Зарегистрируйтесь на https://hub.docker.com (если ещё нет).
2. Войдите из терминала:

```bash
docker login
```

## Шаг 2. Пересоберите образ с правильным именем

Имя образа в Docker Hub обязано начинаться с вашего логина.
ВПИШИТЕ свой логин вместо `USERNAME`:

```bash
cd ../task04-compose-files
docker build -t USERNAME/myapp-web:latest .
docker images | grep myapp-web
```

## Шаг 3. Опубликуйте

```bash
docker push USERNAME/myapp-web:latest
```

Откройте страницу репозитория на hub.docker.com — образ там.

## Шаг 4. Проверка «на чистой машине»

Удалите локальный образ и запустите стек так, чтобы образ приехал
из Docker Hub:

```bash
docker compose down
docker rmi USERNAME/myapp-web:latest
```

В `docker-compose.yml` у сервиса `web` замените `build: .` на:

```yaml
    image: USERNAME/myapp-web:latest
```

и запустите:

```bash
docker compose up -d
curl http://localhost:5001
```

В логах pull видно, что образ скачался из реестра.

## Результат

**В отчёт:** вывод `docker push` и ответ на вопрос: чем `build: .`
отличается от `image: ...` в compose-файле?

> Нет аккаунта / не хочется регистрироваться — сделайте то же самое
> на локальном registry: это задание pro07.
