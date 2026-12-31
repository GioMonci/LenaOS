import os
import signal
import sys
from pathlib import Path

from PySide6.QtCore import QObject, Property, QTimer, QUrl, Signal, Slot
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine


class SimulatedSmoker(QObject):
    INITIAL_PIT = 250
    pitTemperatureChanged = Signal()

    def __init__(self, parent=None):
        super().__init__(parent)
        self._pit = self.INITIAL_PIT

    @Property(int, notify=pitTemperatureChanged)
    def pitTemperature(self):
        return self._pit

    @Property(int, constant=True)
    def meatTemperature(self):
        return 164

    def _set_pit(self, temperature):
        if self._pit != temperature:
            self._pit = temperature
            self.pitTemperatureChanged.emit()

    @Slot()
    def increasePit(self):
        self._set_pit(self._pit + 5)

    @Slot()
    def resetPit(self):
        self._set_pit(self.INITIAL_PIT)


def load_ui():
    rotation = os.getenv("LENAOS_ROTATION", "0")
    if rotation not in ("0", "180"):
        raise SystemExit("LENAOS_ROTATION must be 0 or 180 degrees.")

    engine = QQmlApplicationEngine()
    # Parenting the model to the engine keeps it alive for the life of the UI.
    smoker = SimulatedSmoker(engine)
    engine.setInitialProperties({"smoker": smoker, "displayRotation": int(rotation)})
    qml = Path(__file__).resolve().parent / "ui" / "Main.qml"
    engine.load(QUrl.fromLocalFile(str(qml)))
    if not engine.rootObjects():
        raise SystemExit(f"Failed to load {qml}. See the Qt errors above.")
    return engine


def main():
    app = QGuiApplication(sys.argv)
    app.setApplicationName("LeñaOS")
    _engine = load_ui()  # Keep the engine alive until app.exec() returns.

    # Give Python a chance to handle Ctrl+C while Qt waits for input.
    signal.signal(signal.SIGINT, lambda *_: app.quit())
    timer = QTimer()
    timer.timeout.connect(lambda: None)
    timer.start(200)

    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
