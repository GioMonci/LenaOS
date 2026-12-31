# Development

## Desktop

Use the same source tree on Windows, macOS and Linux. Each machine gets
its own virtual environment. Running from source needs no compilation.
[Build a desktop app](#build-a-desktop-app) only when you want a standalone copy.

### Prerequisites

Install Git and standard 64-bit [Python](https://www.python.org/downloads/).
Python 3.12–3.14 is a good starting point. The current [desktop pins](../../requirements/desktop.txt)
include Qt, so a separate Qt SDK is unnecessary.

| Host | What to check |
| --- | --- |
| Windows | Use PowerShell or Command Prompt with the Python launcher (`py`). Check `py -3 --version`. If you have only `python`, use it in place of `py -3`. |
| macOS | Use Terminal and check `python3 --version`. Qt 6.12 targets macOS 14.4 or newer on Intel and Apple silicon. |
| Linux | Use a graphical desktop and check `python3 --version`. The pinned Qt 6.12 wheels require glibc 2.34+ on x86-64 or 2.39+ on ARM64. |

On Debian or Ubuntu, install the following if missing. `binutils` is for packaging.

```sh
sudo apt update
sudo apt install git python3-venv binutils libegl1 libgl1 libxkbcommon-x11-0 \
  libxcb-cursor0 libxcb-icccm4 libxcb-keysyms1 libxcb-image0 libxcb-render-util0
```

For other distributions, see [Qt's Linux libraries](https://doc.qt.io/qt-6/linux-requirements.html).
Use a matching [Qt platform and architecture](https://doc.qt.io/qt-6/supported-platforms.html)
and standard CPython if pip reports that a wheel is unavailable.

### Get the project

For a new checkout, run these commands on any desktop. If you already
have the repository, open a terminal at its root.

```text
git clone https://github.com/GioMonci/LenaOS.git
cd LenaOS
```

When switching computers, push the changes you want to share from the
first checkout. In the other checkout, check `git status`, preserve local
edits, then run `git pull --ff-only` on the same branch. Reinstall the
requirements if they changed.

### Create and activate the environment

Choose one block. Create `.venv` once per checkout. On later visits,
repeat just the activation line in each new terminal.

**Windows PowerShell**

```powershell
py -3 -m venv .venv
.\.venv\Scripts\Activate.ps1
```

**Windows Command Prompt** (also works if PowerShell blocks activation scripts)

```bat
py -3 -m venv .venv
.venv\Scripts\activate.bat
```

**macOS and Linux** (zsh or bash)

```sh
python3 -m venv .venv
source .venv/bin/activate
```

### Install and run

All desktop commands below use the activated environment. Repeat the
install after dependency changes. If using an editor, select the Python
interpreter inside this checkout's `.venv`.

```text
python -m pip install -r requirements.txt
python src/main.py
```

An 800 × 480 window should show **SIMULATED**. Click **Test +5°F** to
raise the pit from 250°F to 255°F and **Reset** to restore 250°F. Meat
stays at 164°F. Close the window or press Ctrl+C in the terminal to stop.

To preview the inverted panel, choose the command for your shell.
The Windows examples clear the temporary setting after the app exits.

**PowerShell**

```powershell
$env:LENAOS_ROTATION = "180"
python src/main.py
Remove-Item Env:LENAOS_ROTATION
```

**Command Prompt**

```bat
set "LENAOS_ROTATION=180"
python src/main.py
set "LENAOS_ROTATION="
```

**macOS and Linux**

```sh
LENAOS_ROTATION=180 python src/main.py
```

### Test and lint

These commands work in each desktop shell. Explicit QML filenames
let the linter receive the same arguments on Windows and Unix.

```text
python -m pip check
pyside6-qmllint src/ui/Main.qml src/ui/TemperatureGauge.qml
python -m unittest discover -s tests -v
```

The tests load the QML offscreen and simulate taps at both rotations.
Test the physical screen separately on the Pi.

### Build a desktop app

Run the same two commands **on each target OS**. [PyInstaller](https://pyinstaller.org/en/stable/)
packages the active Python interpreter, Qt, QML and SVG icons for the host
platform. The [optional build requirements](../../requirements/build.txt)
include the desktop dependencies.

```text
python -m pip install -r requirements/build.txt
python tools/build.py
```

| Host | Launch the build from the repository root | What to keep together |
| --- | --- | --- |
| Windows | `.\dist\LenaOS\LenaOS.exe` | Entire `dist\LenaOS\` folder |
| macOS | `open dist/LenaOS.app` | Entire `LenaOS.app` bundle |
| Linux | `./dist/LenaOS/LenaOS` | Entire `dist/LenaOS/` folder |

Check the icons and both buttons in the packaged app. Rebuild after code
or UI changes. Git ignores `.venv/`, `build/` and `dist/`. Share source via
Git and recreate the environment on each computer. Use the Pi's system
Python for hardware deployment.

## Transfer from a desktop

For the persistent Pi checkout, use [Start on boot](#start-on-boot).
For a temporary test of local changes, use OpenSSH `ssh` and `scp`.
Install the [OpenSSH Client](https://learn.microsoft.com/en-us/windows-server/administration/openssh/openssh-overview)
optional feature on Windows if needed. On Linux use your distribution's
OpenSSH client package. macOS includes the client.

Run these commands from the repository root in PowerShell, Command Prompt,
bash or zsh. Replace `user@hostname.local` with your Pi login and hostname
or IP address. Check for local edits first. The copy replaces matching
files in `~/LenaOS-demo` and leaves the service checkout alone.

```text
ssh user@hostname.local "mkdir -p LenaOS-demo/src LenaOS-demo/tests LenaOS-demo/requirements"
scp -r src/main.py src/ui user@hostname.local:LenaOS-demo/src/
scp tests/test_smoke.py user@hostname.local:LenaOS-demo/tests/
scp requirements/pi.apt user@hostname.local:LenaOS-demo/requirements/
scp LICENSE user@hostname.local:LenaOS-demo/
ssh user@hostname.local
```

## Run on the Pi

Run the remaining Linux commands **in the Pi SSH session**. On Raspberry
Pi OS Lite (64-bit Trixie), use [pi.apt](../../requirements/pi.apt) with
one package name per line. The system Python, Qt bindings, QML modules and
EGLFS plugin all come from the Pi distribution. Install on first setup
and whenever this package list changes.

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
If you paused the boot service for this test, restore it with `lena start`.

## Start on boot

Use a dedicated checkout in `~/LenaOS` for the service. The separate
`~/LenaOS-demo` directory above is for temporary foreground tests. Only
one EGLFS process can own the screen, so stop the other one first.

From any host, connect with `ssh user@hostname.local`. If the Pi has no
checkout yet, run this in the Pi shell.

```sh
git clone https://github.com/GioMonci/LenaOS.git ~/LenaOS
```

For an existing checkout, review `git status` in `~/LenaOS` and preserve
local edits before running `git pull --ff-only`. The Pi can only pull
changes already pushed to GitHub.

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

For the desktop preview, see [Install and run](#install-and-run).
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
