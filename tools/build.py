"""Build a desktop app for the current operating system."""

from pathlib import Path

from PyInstaller.__main__ import run


if __name__ == "__main__":
    src = Path(__file__).resolve().parents[1] / "src"
    run(
        [
            "--name=LenaOS",
            "--windowed",
            "--specpath=build",
            f"--add-data={src / 'ui'}:ui",
            # QML loads these modules dynamically.
            "--hidden-import=PySide6.QtQuick",
            "--hidden-import=PySide6.QtQuickControls2",
            "--hidden-import=PySide6.QtSvg",
            str(src / "main.py"),
        ]
    )
