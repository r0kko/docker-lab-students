# SSH-сервер в контейнере Ubuntu

## Запуск контейнера

Запускаем `ubuntu-ssh` из локального образа `ubuntu` (Ubuntu 26.04.1 LTS). Порт 22 доступен с хоста по адресу `127.0.0.1:2222`.

```text
$ docker run -d -p 127.0.0.1:2222:22 --name ubuntu-ssh ubuntu sleep infinity
```

## Установка и настройка OpenSSH

Устанавливаем `openssh-server`. Разрешаем вход по публичному ключу, отключаем парольную и интерактивную аутентификацию. Проверяем конфигурацию через `sshd -t` и запускаем сервер.

```text
kbdinteractiveauthentication no
passwordauthentication no
permitrootlogin prohibit-password
pubkeyauthentication yes
```

## Ответ сервера с хоста

Передаём команде SSH параметры входа для пользователя `root` и порта `2222`. Клиент проверяет ключ хоста контейнера и получает баннер. Сервер предлагает метод `publickey` и отклоняет вход без клиентского ключа.

```text
debug1: Remote protocol version 2.0, remote software version OpenSSH_10.2p1 Ubuntu-2ubuntu3.8
root@127.0.0.1: Permission denied (publickey).
```

<div><hr></div>

# Задание 1. SSH-сервер в контейнере

**Что делаем:** превращаем контейнер с Ubuntu в мини-сервер с SSH-доступом.

**Зачем:** учимся заходить в работающий контейнер «по-настоящему» —
так же, как на удалённый сервер.

## Шаг 1. Запустите контейнер с пробросом порта

```bash
docker run -d -p 2222:22 --name ubuntu-ssh ubuntu sleep infinity
```

(`sleep infinity` держит контейнер живым; в вебинаре был `bash`,
он завершается — нам нужен живой контейнер.)

## Шаг 2. Установите SSH-сервер внутри

Зайдите в контейнер:

```bash
docker exec -it ubuntu-ssh bash
```

Внутри выполните:

```bash
apt-get update
apt-get install -y openssh-server
mkdir -p /run/sshd
```

## Шаг 3. Разрешите вход по ключу

Откройте `/etc/ssh/sshd_config` (редактора нет — используйте sed):

```bash
sed -i 's/^#\?PubkeyAuthentication.*/PubkeyAuthentication yes/' /etc/ssh/sshd_config
sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin prohibit-password/' /etc/ssh/sshd_config
```

## Шаг 4. Запустите sshd

```bash
/usr/sbin/sshd
```

Выйдите: `exit`.

## Шаг 5. Проверьте с хоста

```bash
ssh -p 2222 root@localhost
```

Спросит пароль — его мы не задавали, вход по паролю закроем,
поэтому просто прервите (Ctrl+C). Главное — SSH **отвечает**,
значит сервер работает. Вход без пароля настроим в следующем задании.

## Результат

**В отчёт:** строку баннера SSH из шага 5 (что сервер ответил).
