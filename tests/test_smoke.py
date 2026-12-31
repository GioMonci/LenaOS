import os
import unittest
from unittest.mock import patch

os.environ["QT_QPA_PLATFORM"] = "offscreen"
os.environ["QT_QUICK_BACKEND"] = "software"

from PySide6.QtCore import QSize
from PySide6.QtGui import QGuiApplication
from PySide6.QtQuick import QQuickItem
from PySide6.QtTest import QTest

from src.main import load_ui


class TouchTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.app = QGuiApplication([])

    def test_temperature_buttons(self):
        with patch.dict(os.environ):
            os.environ.pop("LENAOS_ROTATION", None)
            self.check_buttons(0)

    def test_rotated_temperature_buttons(self):
        with patch.dict(os.environ, LENAOS_ROTATION="180"):
            self.check_buttons(180)

    def check_buttons(self, rotation):
        self.assertEqual(self.app.platformName(), "offscreen")
        engine = load_ui()
        window = engine.rootObjects()[0]
        self.assertTrue(QTest.qWaitForWindowExposed(window, 2000))
        self.assertEqual(window.size(), QSize(800, 480))
        self.assertEqual(window.contentItem().rotation(), rotation)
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
