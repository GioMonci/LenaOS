---
name: verify
description: Check LeñaOS Python, QML and dependency changes on the desktop and identify what still needs Raspberry Pi hardware.
---

# Verify LeñaOS

From the repository root, use the [desktop environment](../../docs/development.md#desktop).
For Python, QML or dependency changes, run the relevant checks below.

```sh
.venv/bin/python -m pip check
.venv/bin/pyside6-qmllint src/ui/*.qml
.venv/bin/python -m unittest discover -s tests -v
```

The [smoke test](../../../tests/test_smoke.py) renders the real QML
offscreen and sends synthetic touches. It checks 800 × 480, pit
250 → 255 → 250°F and meat fixed at 164°F.

For visible changes, inspect the desktop screen for clipping and readability.
For documentation changes, check links and affected commands. Report which
checks ran and any failures. Reserve EGLFS, device permissions and physical
touch alignment for the [Pi check](../../docs/development.md#run-on-the-pi).
