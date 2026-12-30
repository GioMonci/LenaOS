---
name: deploy
description: Prepare or perform a requested LeñaOS demo transfer from macOS to Raspberry Pi OS Lite over SSH and check the fullscreen EGLFS launch.
---

# Deploy the demo

1. Use the [hardware notes](../../docs/hardware.md) to confirm the target
   and [verify](../verify/SKILL.md) the local demo.
2. Use the [Mac transfer commands](../../docs/development.md#transfer-from-the-mac).
   If the user asks for instructions, provide the commands only. For a requested
   deployment, use the supplied SSH destination and check the demo directory
   for unrelated edits before replacing files. Keep the Mac virtual environment local.
3. Follow [Run on the Pi](../../docs/development.md#run-on-the-pi) for Trixie
   dependencies, the offscreen check and the foreground EGLFS command.
   Run the app as the normal SSH user. Keep system startup unchanged.
4. Report transfer, smoke test, launch and physical observations separately.
   If the screen or touch response is unavailable to you, leave those checks
   open. Use Ctrl+C to stop a temporary test launch.
