import os
import unittest

os.environ["QT_QPA_PLATFORM"] = "offscreen"
os.environ["QT_QUICK_BACKEND"] = "software"

from PySide6.QtCore import QSize
from PySide6.QtGui import QGuiApplication
from PySide6.QtQuick import QQuickItem
from PySide6.QtTest import QTest

from src.main import load_ui


class TouchTest(unittest.TestCase):
    def test_temperature_buttons(self):
        app = QGuiApplication([])
        self.assertEqual(app.platformName(), "offscreen")
        engine = load_ui()
        window = engine.rootObjects()[0]
        self.assertTrue(QTest.qWaitForWindowExposed(window, 2000))
        self.assertEqual(window.size(), QSize(800, 480))
        self.assertFalse(window.grabWindow().isNull())

        pit = window.findChild(QQuickItem, "PITReading")
        meat = window.findChild(QQuickItem, "MEATReading")
        device = QTest.createTouchDevice()

        def tap(name):
            button = window.findChild(QQuickItem, name)
            center = button.mapToScene(button.boundingRect().center()).toPoint()
            touch = QTest.touchEvent(window, device, False)
            touch.press(0, center, window).commit()
            touch.release(0, center, window).commit()

        def check_readings(expected_pit):
            self.assertEqual(pit.property("text"), str(expected_pit))
            self.assertEqual(meat.property("text"), "164")

        check_readings(250)
        tap("testButton")
        check_readings(255)
        tap("resetButton")
        check_readings(250)
        window.close()
