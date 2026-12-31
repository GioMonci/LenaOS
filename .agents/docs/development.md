# Development

## Desktop

Run from the repository root. Python 3.14 is the primary Mac setup.

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python src/main.py
```

Close the window or press Ctrl+C to stop. See the [verify skill](../skills/verify/SKILL.md)
for checks that run without a display.

## Dependencies

- [requirements.txt](../../requirements.txt) loads the [desktop pins](../../requirements/desktop.txt).
  The tested Mac combinations are Python 3.14 with PySide6 Essentials 6.12.1
  and Python 3.9 with 6.8.2.1. Essentials provides Qt Quick, QtTest and the QML linter.
- [pi.apt](../../requirements/pi.apt) lists one Trixie package per line.
  Keep it to package names only. Use the Pi's system Python so the bindings,
  QML modules and EGLFS plugin come from the same distribution.
- When changing a dependency, update the affected list and run the checks
  in that environment. Keep the QML compatible with Qt 6.8 on the Pi.

## Transfer from the Mac

Set `PI` to the SSH destination. From the repository root, copy the local
demo, test and package list into `~/LenaOS-demo`. Repeating this replaces
matching files in that directory. The transfer includes uncommitted work.

```sh
PI=user@hostname.local
COPYFILE_DISABLE=1 tar -czf - src/main.py src/ui tests/test_smoke.py requirements/pi.apt LICENSE | \
  ssh "$PI" 'mkdir -p ~/LenaOS-demo && tar -xzf - -C ~/LenaOS-demo'
ssh "$PI"
```

## Run on the Pi

In the SSH session, install the packages on first setup and whenever the
Pi package list changes.

```sh
cd ~/LenaOS-demo
sudo apt update
sudo apt install $(cat requirements/pi.apt)
```

Run the offscreen check. If the boot service is active, stop it with
`lena quit` before launching a foreground copy on the DSI display.

```sh
cd ~/LenaOS-demo
python3 -m unittest discover -s tests -v
LENAOS_ROTATION=180 QT_QPA_PLATFORM=eglfs QT_QPA_EGLFS_HIDECURSOR=1 python3 src/main.py
```

Check the screen edges, the SIMULATED label and both buttons. A tap on
Test +5°F should change the pit from 250°F to 255°F. Reset should restore
250°F. Meat should stay at 164°F. Press Ctrl+C in SSH to stop.

## Start on boot

Use a dedicated checkout in `~/LenaOS` for the service. The separate
`~/LenaOS-demo` directory above is for temporary foreground tests. Only
one EGLFS process can own the screen, so stop the other one first.

If the Pi has no checkout yet, run this in the Pi shell.

```sh
git clone https://github.com/GioMonci/LenaOS.git ~/LenaOS
```

With the [installer](../../deploy/install) present, run these as the normal
Pi user. The installer uses sudo for package and service operations.

```sh
cd ~/LenaOS
sudo apt update
./deploy/install
lena status
```

The installer checks the dependencies, runs the offscreen test and installs
[the service](../../deploy/lenaos@.service) and [the control command](../../deploy/lena).
Run it again after changing the service or the command. For Python or QML
changes in the checkout, use `lena restart`.

| SSH command | Effect |
| --- | --- |
| `lena quit` | Stop the display until started again or the Pi reboots |
| `lena start` | Start the display now |
| `lena restart` | Reload the application from disk |
| `lena status` | Show the service state |
| `lena logs` | Show the last 30 journal entries |

The service runs under the account that installed it. SSH disconnects
leave it running. Ctrl+C affects the foreground terminal process. For
the service, `lena quit` asks systemd to [send SIGINT](https://manpages.debian.org/trixie/systemd/systemd.kill.5.en.html),
which uses the same Qt shutdown handler. An intentional stop leaves boot
startup enabled.

To stop the display and disable future boot startup, run
`sudo systemctl disable --now "lenaos@$(id -un).service"`. Restore both
with `sudo systemctl enable --now "lenaos@$(id -un).service"`.

## Display rotation

LeñaOS accepts `LENAOS_ROTATION=0` or `180`. Direct launches default to 0°.
The [Pi service](../../deploy/lenaos@.service) uses 180° for the
[current enclosure](hardware.md#mounting-and-orientation). This setting
affects the app only. Leave the Linux console and touch settings alone.

Preview the inverted image locally with `LENAOS_ROTATION=180 .venv/bin/python src/main.py`.
After copying the updated code and unit to `~/LenaOS` on an existing Pi,
run `~/LenaOS/deploy/install` once to replace the installed unit and restart
the service. A restart alone would reuse the old unit.

For an upright enclosure, run `sudo systemctl edit "lenaos@$(id -un).service"`
on the Pi and save this override above the editor's separator.

```ini
[Service]
Environment=LENAOS_ROTATION=0
```

Run `lena restart` to apply it. Change the override to `180` to flip back.
Verify the orientation and tap both buttons on the actual panel.

## Troubleshooting

For missing imports, check the first QML error against the Pi package list.
For a blank display or missed taps, check `id`, `ls -l /dev/dri /dev/input/event*`
and whether another process owns the display. Prefix the launch with
`QT_LOGGING_RULES='qt.qpa.*=true'` for [Qt platform diagnostics](https://doc.qt.io/qt-6/embedded-linux.html).
