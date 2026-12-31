# Raspberry Pi target

## Observed during setup

| Component | Details |
| --- | --- |
| Board | Raspberry Pi 3 Model B+, ARM64 |
| OS | Raspberry Pi OS Lite, Debian 13 Trixie, Python 3.13.5 |
| Qt | PySide6 6.8.2.1 imports, EGLFS plugin present |
| Graphics | `/dev/dri/card0` and `/dev/dri/renderD128` |
| Screen | Original Raspberry Pi 7-inch Touch Display (V1), 800 × 480 landscape on DSI-1 |
| Mount | Pi 3B+ on the display conversion board's standoffs in a OneNineDesign-style case |
| Touch | FT5x06 detected. Let Qt discover the input device dynamically. |
| SPI | SPI0 enabled with `/dev/spidev0.0` and `/dev/spidev0.1` |

## Mounting and orientation

The [original Touch Display](https://www.raspberrypi.com/documentation/accessories/display.html)
has a conversion board under the Pi. The ribbon cable carries display and
touch data. The Pi's ports line up with the enclosure cutouts, but the
panel's native image is upside down when the case stands upright.

Leave the assembly in place. The [Pi service](../../deploy/lenaos@.service)
requests a [180° rotation](development.md#display-rotation) in LeñaOS.
Keep the touch controller at its native orientation. After deployment,
check that the logo is at the top left and both bottom buttons respond
where tapped.

### Outer case screws

The [Touch Display V1 drawing](https://pip.raspberrypi.com/documents/RP-008246-DS)
marks four outer M3 holes for the case and four inner M2.5 holes for the
board. Use M3 × 0.5 machine screws for the outer tabs. Measure the
thickness from the screw head's seat in the plastic to the tab and the
clearance underneath before choosing a length. The drawing shows only
2.5 mm of nominal tab height. Leave clearance between the screw tip and
the display back. The original case screw length is unconfirmed.

For example, if the plastic at the mounting hole is 2 mm thick, a
4 mm pan-head screw projects 2 mm past it. Check that projection with
the shell off and compare it with the gap on the actual panel. Use a
shorter screw or an M3 washer if the tip could contact the panel.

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
