# How the demo works

[main.py](../../src/main.py) starts the Qt event loop and loads
[Main.qml](../../src/ui/Main.qml) relative to the Python file. The QML engine
owns the `SimulatedSmoker` object, so it remains available for the life of
the screen. `setInitialProperties` supplies it as the required `smoker`
property when the window is created.

## Follow a tap

1. **Slot** — The Test +5°F button calls `smoker.increasePit()` on click.
   Python's `@Slot()` exposes that method to QML. Reset calls `resetPit()`.
2. **Property** — Python stores the pit value and exposes it through the
   read-only `pitTemperature` property. The meat reading is constant at 164°F.
3. **Signal** — Once the stored value changes, Python emits
   `pitTemperatureChanged`. Resetting an already-reset pit emits nothing.
4. **Binding** — Qt reevaluates `temperature: root.smoker.pitTemperature`.
   [TemperatureGauge.qml](../../src/ui/TemperatureGauge.qml) updates its
   text and requests a canvas repaint when the fill fraction changes.

Keep the binding intact. Assigning a value directly to the gauge's
`temperature` from a click handler would replace the binding. The dial
stops filling at 500°F for pit and 250°F for meat. The digits show the
actual simulated value.

## Display rotation

Python reads `LENAOS_ROTATION` once at launch and passes the angle to QML
as the required integer property `displayRotation`. It stays fixed for the
life of the window, so it needs no change signal.

The binding `contentItem.rotation: displayRotation` rotates the entire
800 × 480 scene around its center. Qt Quick uses the same transform to
map touches into button coordinates. A second touch rotation would undo
that mapping. The [EGLFS rotation variable](https://doc.qt.io/qt-6.8/embedded-linux.html)
doesn't rotate OpenGL-backed Qt Quick windows.

## Event loop

The same QML window runs on the desktop and fullscreen with EGLFS. The
200 ms timer lets Python process Ctrl+C while Qt waits for input. Changes
to the readings travel through signals independently of that timer.
Keep future blocking sensor reads off the GUI thread.
