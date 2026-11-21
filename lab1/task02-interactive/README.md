# Интерактивный контейнер Ubuntu

## Запуск контейнера

```text
$ docker run --name ipr-lab1-task02-ubuntu --env TERM=dumb -it ubuntu bash
```

Запустим `bash` в контейнере Ubuntu. Флаг `-i` оставляет стандартный ввод открытым, а `-t` выделяет псевдотерминал. Посмотрим каталоги командой `ls` и проверим пользователя через `whoami`. В ответ получим `root`.

## Проверка операционной системы

```text
root@343b7d86bcf7:/# cat /etc/os-release
PRETTY_NAME="Ubuntu 26.04.1 LTS"
NAME="Ubuntu"
VERSION_ID="26.04"
VERSION="26.04.1 LTS (Resolute Raccoon)"
VERSION_CODENAME=resolute
ID=ubuntu
ID_LIKE=debian
HOME_URL="https://www.ubuntu.com/"
SUPPORT_URL="https://help.ubuntu.com/"
BUG_REPORT_URL="https://bugs.launchpad.net/ubuntu/"
PRIVACY_POLICY_URL="https://www.ubuntu.com/legal/terms-and-policies/privacy-policy"
UBUNTU_CODENAME=resolute
LOGO=ubuntu-logo
```

Сравним `/etc/os-release` внутри контейнера с выводом `sw_vers` на хосте. В контейнере работает Ubuntu, на хосте — macOS 27.2.1.

## Завершение контейнера

```text
root@343b7d86bcf7:/# exit
exit

$ docker ps (фильтр по имени)
NAMES     STATUS

$ docker ps -a (фильтр по имени)
NAMES                    STATUS
ipr-lab1-task02-ubuntu   Exited (0) 14 seconds ago
```

Введём `exit` и проверим оба списка. Вместе с Bash завершается основной процесс контейнера. В `docker ps` контейнера уже нет, а в `docker ps -a` увидим `Exited (0)`.

<div><hr></div>

# Задание 2. Интерактивный контейнер

**Что делаем:** запускаем контейнер с Ubuntu и работаем внутри него,
как в обычной консоли Linux.

## Шаг 1. Запустите контейнер

```bash
docker run -it ubuntu bash
```

Разбор флагов:
- `-i` — интерактивный режим (держим stdin открытым);
- `-t` — выделяем псевдотерминал;
- `bash` — команда, которая запускается внутри.

Вы «провалитесь» внутрь контейнера: приглашение командной строки
сменится на `root@<id>:/#`.

## Шаг 2. Поработайте внутри

```bash
ls
whoami
cat /etc/os-release | head -2
```

Сравните вывод `cat /etc/os-release` внутри контейнера и на своей машине
(второй терминал) — это разные системы!

## Шаг 3. Выйдите

```bash
exit
```

## Шаг 4. Найдите завершившийся контейнер

```bash
docker ps -a
```

## Результат

**В отчёт:** вывод `cat /etc/os-release` из контейнера и ответ на вопрос:
что произошло с контейнером после `exit` — почему он виден в `docker ps -a`,
но не в `docker ps`?
