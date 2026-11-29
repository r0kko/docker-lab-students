# Копирование файлов между контейнером и хостом через SCP

## Параметры подключения

Подключаемся к `ubuntu-ssh` по адресу `root@127.0.0.1`. Параметры входа передаём SSH и SCP. Путь к учебному ключу указываем через `-i`. Для порта `2222` используем `-p` в SSH и `-P` в SCP.

## Из контейнера на хост

Запускаем через SSH команду создания `/root/testfile.txt`. Копируем файл на хост через SCP и проверяем содержимое.

```text
$ cat testfile.txt
Hello from container
```

## С хоста в контейнер

Создаём на хосте `hostfile.txt` и передаём его через SCP в `/root/`. Запускаем через SSH команду чтения файла в контейнере.

```text
$ ssh -i "$key" -p 2222 root@127.0.0.1 'cat /root/hostfile.txt'
Hello from host
```

## Сверка копий

Обе команды SCP завершаются с кодом 0. Сравниваем содержимое и SHA-256 каждого файла на хосте и в контейнере. Для каждого файла данные совпадают.

<div><hr></div>

# Задание 3. Передача файла из контейнера (scp)

**Что делаем:** создаём файл внутри контейнера и забираем его на хост
по SSH — без пароля.

## Шаг 1. Создайте файл в контейнере

```bash
ssh -i ~/.ssh/docker_lab_key -p 2222 root@localhost \
  'echo "Hello from container" > /root/testfile.txt'
```

Обратите внимание: команду можно передать прямо в ssh, не заходя
в интерактивную сессию.

## Шаг 2. Заберите файл на хост

```bash
scp -i ~/.ssh/docker_lab_key -P 2222 root@localhost:/root/testfile.txt ./
cat testfile.txt
```

Разбор:
- `scp` — копирование по SSH;
- `-P 2222` — у scp порт задаётся большой буквой (у ssh — маленькой,
  частая путаница!);
- `./` — куда класть (текущая папка).

## Шаг 3 (наоборот). Отправьте файл в контейнер

```bash
echo "Hello from host" > hostfile.txt
scp -i ~/.ssh/docker_lab_key -P 2222 hostfile.txt root@localhost:/root/
ssh -i ~/.ssh/docker_lab_key -p 2222 root@localhost 'cat /root/hostfile.txt'
```

## Результат

**В отчёт:** вывод `cat testfile.txt` на хосте и `cat /root/hostfile.txt`
в контейнере.

> После задания контейнер можно убрать: `docker rm -f ubuntu-ssh`.
