# Копирование файлов между контейнером и хостом через SCP

## Параметры подключения

Подключимся к `root@127.0.0.1` с учебным ключом. Для обеих команд передадим ключ через `-i`. Порт `2222` укажем через `-p` в SSH и через `-P` в SCP.

## Из контейнера на хост

Через SSH создадим `/root/testfile.txt`, скопируем его на хост по SCP и прочитаем локальную копию.

```text
$ cat testfile.txt
Hello from container
```

## С хоста в контейнер

Создадим `hostfile.txt` на хосте, передадим его в `/root/` и прочитаем через SSH.

```text
$ ssh -i "$key" -p 2222 root@127.0.0.1 'cat /root/hostfile.txt'
Hello from host
```

## Сверка копий

Сравним файлы побайтно и по SHA-256. У каждой копии сумма совпадает с исходной. Обе команды SCP завершаются с кодом 0.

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
