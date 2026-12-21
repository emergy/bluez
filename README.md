# BlueZ per-device reconnect policy

[Русский](README_ru.md)

AirPods can drop their Bluetooth link to a Linux PC when you switch playback to a phone. BlueZ sees a connection timeout and calls `reconnect_timeout()`, taking the headphones back. These packages add `[Policy] ReconnectExcludeAddresses` to the distribution's BlueZ package. Listed devices stay disconnected after link loss, including when they go out of range. Manual connection and reconnection after system resume keep their usual behavior. [Upstream discussion](https://github.com/bluez/bluez/issues/128)

## Install on amd64

Choose the command for your installed distribution. For Debian, use the channel configured in your official Debian sources. After a Debian release the next successful daily publication updates both channels. Ubuntu codenames in the table are current as of 2026-12-21. Installation from Pages requires a published, signed archive.

| Distribution | Run in your shell |
|---|---|
| Debian stable | `suite=stable` |
| Debian testing | `suite=testing` |
| Ubuntu 26.04 LTS | `suite=resolute` |
| Ubuntu 26.10 | `suite=stonking` |

**1. Verify the target and the signing key.** Run the following in the same shell. The check prints `OK` when the target and the primary key fingerprint both match. The repository also contains the [public key](archive-key.asc). Install `curl` and `gpg` with APT if needed.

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

**2. Enable the archive and install BlueZ.** Continue after both checks succeed. At equal priority (500), APT chooses the newer version. When the distribution publishes a newer package first, a normal upgrade can temporarily restore the distribution’s Bluetooth behavior. Local pins or `APT::Default-Release` can change that choice. Check the candidate below.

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
Valid-Until-Max: 604800
EOF_APT
sudo tee /etc/apt/preferences.d/emergy-bluez >/dev/null <<'EOF_PIN'
Package: bluez
Pin: origin emergy.github.io
Pin-Priority: 500
EOF_PIN
sudo apt update
apt-cache policy bluez
```

For an existing Debian installation using a codename in `emergy-bluez.sources`, change its `Suites:` line to `stable` or `testing` and run `sudo apt update`. When migrating from earlier instructions, also change priority 700 to 500 and add `Valid-Until-Max` as shown above. Patched versions contain `reconnect`. Run `sudo apt install bluez`. Subsequent versions arrive with `apt upgrade`.

**3. Configure the headphones.** Find their address with `bluetoothctl devices Paired`. Open `sudoedit /etc/bluetooth/main.conf` and add this line to the existing `[Policy]` section, using your device's address. Separate multiple addresses with commas.

```ini
ReconnectExcludeAddresses=02:00:00:00:00:01
```

Run `sudo systemctl restart bluetooth` (this disconnects active Bluetooth devices). Connect the headphones to Linux, switch them to the phone and play audio. Check that the phone keeps playback and that you can reconnect manually from Linux.

## Freshness and rollback

Each release is checked daily. If one release fails, the others can still publish. Each signed index expires seven days after its last successful check. APT reports expiration during `apt update`. To roll back, temporarily set `Components: main rollback`, run `sudo apt update`, choose a version with `apt-cache madison bluez`, then run `sudo apt install --allow-downgrades bluez=VERSION`. Restore `Components: main` afterwards. A normal upgrade will select the current candidate again.

Previously published base versions retain their `+reconnect` suffix to upgrade existing installations. This suffix can sort above the next official suffix, such as `+b1` on the same base. New bases use `+0reconnect`. BlueZ logs invalid device addresses in the Bluetooth service journal.

## Return to the distribution package

Remove the two `emergy-bluez` APT configuration files created above and the `ReconnectExcludeAddresses` line. Run `sudo apt update` and `apt-cache madison bluez`. Select the version from your distribution and run `sudo apt install --allow-downgrades bluez=VERSION`, substituting that exact version. Restart Bluetooth.
