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

Run the offscreen check, then start fullscreen on the attached DSI display.

```sh
cd ~/LenaOS-demo
python3 -m unittest discover -s tests -v
QT_QPA_PLATFORM=eglfs QT_QPA_EGLFS_HIDECURSOR=1 python3 src/main.py
```

Check the screen edges, the SIMULATED label and both buttons. A tap on
Test +5°F should change the pit from 250°F to 255°F. Reset should restore
250°F. Meat should stay at 164°F. Press Ctrl+C in SSH to stop.

## Troubleshooting

For missing imports, check the first QML error against the Pi package list.
For a blank display or missed taps, check `id`, `ls -l /dev/dri /dev/input/event*`
and whether another process owns the display. Prefix the launch with
`QT_LOGGING_RULES='qt.qpa.*=true'` for [Qt platform diagnostics](https://doc.qt.io/qt-6/embedded-linux.html).
