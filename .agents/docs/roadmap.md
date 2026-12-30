# LeñaOS roadmap

## Current demo

- [x] Display simulated pit and meat readings in an 800 × 480 Qt Quick UI.
- [x] Test desktop rendering and synthetic button taps on the Mac.
- [ ] Verify fullscreen EGLFS, touch alignment and clean shutdown on the Pi.

## Next

- [ ] Add GitHub Actions for dependency checks, QML lint and the headless
  smoke test. Keep physical display and touch checks separate.

## Later

- Extend simulation and show temperature history.
- Read two MAX31856 channels over SPI and surface probe faults explicitly.
- Add logging, alarms and automatic startup.

Keep the demo usable without sensors. Mark hardware work complete only
after it has run on the target.
