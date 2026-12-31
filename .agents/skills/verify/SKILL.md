---
name: verify
description: Check LeñaOS Python, QML, dependencies and desktop builds on Windows, macOS or Linux. Identify checks that need the Raspberry Pi.
---

# Verify LeñaOS

Run from the repository root with the host's [desktop environment](../../docs/development.md#desktop)
activated. For Python, QML or dependency changes, run the relevant checks.

```text
python -m pip check
pyside6-qmllint src/ui/Main.qml src/ui/TemperatureGauge.qml
python -m unittest discover -s tests -v
```

The [smoke tests](../../../tests/test_smoke.py) use offscreen software
rendering and synthetic touches at 0° and 180°. Check for an 800 × 480
window, pit 250 → 255 → 250°F and meat fixed at 164°F.

For packaging changes, [build on the target OS](../../docs/development.md#build-a-desktop-app)
and launch the result outside the checkout. Check the icons, both controls
and exit behavior. Report the OS tested and any unverified platforms.

For documentation changes, check links and affected commands. Reserve
EGLFS, permissions and physical touch alignment for the [Pi check](../../docs/development.md#run-on-the-pi).
