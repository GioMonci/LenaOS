# Raspberry Pi target

## Observed during setup

| Component | Details |
| --- | --- |
| Board | Raspberry Pi 3 Model B+, ARM64 |
| OS | Raspberry Pi OS Lite, Debian 13 Trixie, Python 3.13.5 |
| Qt | PySide6 6.8.2.1 imports, EGLFS plugin present |
| Graphics | `/dev/dri/card0` and `/dev/dri/renderD128` |
| Screen | DSI-1 connected at 800 × 480 in landscape |
| Touch | FT5x06 detected. Let Qt discover the input device dynamically. |
| SPI | SPI0 enabled with `/dev/spidev0.0` and `/dev/spidev0.1` |

## Display and touch

The [foreground demo](development.md#run-on-the-pi) launched through
EGLFS on the 800 × 480 DSI panel. Qt reported Broadcom VC4 V3D 2.1 and
OpenGL ES 2.0. Both touch targets worked on the panel and Ctrl+C over SSH
exited cleanly.

The offscreen smoke test passed on the Pi. The [boot service](development.md#start-on-boot)
ran under the normal Pi account. The operator confirmed that `lena quit`
stopped the display and that it returned automatically after a reboot
without an SSH login.

## Planned probes

Two Type K thermocouples would each use a MAX31856 on SPI0. The proposed
chip selects are CE0 for the pit and CE1 for the meat. Wiring and readings
remain unverified. The demo has no SPI or GPIO dependencies.

Before writing a driver, check the [MAX31856 datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/MAX31856.pdf)
for register layout, SPI mode, timing and fault handling.
