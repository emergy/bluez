# Настройка переподключения BlueZ для отдельных устройств

[English](README.md)

Когда переключаешь звук с Linux на телефон, AirPods могут разорвать Bluetooth-соединение с ПК. BlueZ регистрирует тайм-аут и вызывает `reconnect_timeout()`, после чего наушники возвращаются к ПК. Эти пакеты добавляют в BlueZ дистрибутива настройку `[Policy] ReconnectExcludeAddresses`. Устройства из списка остаются отключёнными при потере связи, в том числе при выходе из зоны действия. Ручное подключение и восстановление связи после сна работают как обычно. [Обсуждение в BlueZ](https://github.com/bluez/bluez/issues/128)

## Установка на amd64

Выполни команду из строки своего дистрибутива. Для Debian выбери тот же канал, что в основных источниках Debian. После выхода нового Debian оба канала переключатся при следующей успешной ежедневной публикации. Кодовые имена Ubuntu в таблице актуальны на 21 декабря 2026 года. Для установки через Pages нужен опубликованный и подписанный APT-репозиторий.

| Дистрибутив | Команда для терминала |
|---|---|
| Debian stable | `suite=stable` |
| Debian testing | `suite=testing` |
| Ubuntu 26.04 LTS | `suite=resolute` |
| Ubuntu 26.10 | `suite=stonking` |

**1. Проверь выпуск, архитектуру и ключ подписи.** Выполни команды в том же терминале. Проверка выведет `OK`, если совпали выпуск, архитектура и полный отпечаток основного ключа. В репозитории также есть [открытый ключ](archive-key.asc). Если нужны `curl` и `gpg`, установи их через APT.

```sh
. /etc/os-release
keyfile=$(mktemp)
case "$ID:$suite" in
    debian:stable|debian:testing)
        LC_ALL=C apt-cache policy | grep -E "o=Debian,a=$suite,n=$VERSION_CODENAME(,|$)" >/dev/null ;;
    ubuntu:*) test "$VERSION_CODENAME" = "$suite" ;;
    *) false ;;
esac &&
    test "$(dpkg --print-architecture)" = amd64 &&
    curl -fsSL https://emergy.github.io/bluez/archive-keyring.gpg -o "$keyfile" &&
    test "$(gpg --batch --show-keys --with-colons "$keyfile" | awk -F: '$1=="fpr"{print $10;exit}')" = 59A3252B17A7CDD583DEEA8E7BDF17D7DBEA74D1 &&
    echo OK
```

**2. Подключи архив и установи BlueZ.** Продолжай после успешной проверки выпуска и ключа. Приоритет 700 выбирает пакет с исправлением при штатном приоритете дистрибутива 500. Если новая сборка завершится ошибкой, останется доступен предыдущий опубликованный пакет. Обновления дистрибутива попадут в пакет после успешной пересборки.

```sh
sudo install -d -m 0755 /etc/apt/keyrings
sudo install -m 0644 "$keyfile" /etc/apt/keyrings/emergy-bluez.gpg
sudo tee /etc/apt/sources.list.d/emergy-bluez.sources >/dev/null <<EOF_APT
Types: deb deb-src
URIs: https://emergy.github.io/bluez/
Suites: $suite
Components: main
Architectures: amd64
Signed-By: /etc/apt/keyrings/emergy-bluez.gpg
EOF_APT
sudo tee /etc/apt/preferences.d/emergy-bluez >/dev/null <<'EOF_PIN'
Package: bluez
Pin: origin emergy.github.io
Pin-Priority: 700
EOF_PIN
sudo apt update
apt-cache policy bluez
```

Если источник BlueZ для Debian подключён по кодовому имени, замени только строку `Suites:` в `emergy-bluez.sources` на `Suites: stable` или `Suites: testing` и выполни `sudo apt update`. Версия кандидата должна содержать `+reconnect`. Выполни `sudo apt install bluez`. Последующие версии устанавливаются обычным `apt upgrade`.

**3. Настрой наушники.** Узнай адрес командой `bluetoothctl devices Paired`. Открой `sudoedit /etc/bluetooth/main.conf` и добавь в существующую секцию `[Policy]` строку ниже со своим адресом. Несколько адресов разделяются запятыми.

```ini
ReconnectExcludeAddresses=02:00:00:00:00:01
```

Выполни `sudo systemctl restart bluetooth` (активные Bluetooth-устройства отключатся). Подключи наушники к Linux, переключи их на телефон и включи звук. Проверь, что звук остаётся на телефоне и что наушники можно вручную подключить с ПК.

## Возврат к пакету дистрибутива

Удали два созданных выше файла настроек APT для `emergy-bluez` и строку `ReconnectExcludeAddresses`. Выполни `sudo apt update`, затем `apt-cache madison bluez`. Выбери версию из своего дистрибутива и выполни `sudo apt install --allow-downgrades bluez=ВЕРСИЯ`, подставив её полностью. Перезапусти Bluetooth.
