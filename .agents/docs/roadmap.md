# LeñaOS roadmap

## Current demo

- [x] Display simulated pit and meat readings in an 800 × 480 Qt Quick UI.
- [x] Test desktop rendering and synthetic button taps on macOS.
- [x] Build and launch the packaged macOS app in both orientations.
- [ ] Verify native Windows launch, tests and packaged app.
- [ ] Verify native Linux desktop launch, tests and packaged app.
- [x] Verify fullscreen EGLFS, touch alignment and clean shutdown on the Pi.
- [x] Verify `lena quit` and automatic startup after a Pi reboot without login.
- [ ] Confirm the 180° view and both touch targets on the mounted Display V1.

## Next

- [ ] Add GitHub Actions for dependency checks, QML lint and the headless
  smoke test. Keep physical display and touch checks separate.

## Later

- Extend simulation and show temperature history.
- Read two MAX31856 channels over SPI and surface probe faults explicitly.
- Add logging and alarms.

Keep the demo usable without sensors. Mark hardware work complete only
after it has run on the target.
