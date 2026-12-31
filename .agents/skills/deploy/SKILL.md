---
name: deploy
description: Transfer LeñaOS from Windows, macOS or Linux to Raspberry Pi OS Lite over SSH and check fullscreen EGLFS or a requested boot service.
---

# Deploy the demo

1. Confirm the [target hardware](../../docs/hardware.md) and
   [verify](../verify/SKILL.md) local changes. For instructions only,
   give commands for the user's shell.
2. For an uncommitted demo, follow [Transfer from a desktop](../../docs/development.md#transfer-from-a-desktop).
   Check the destination for unrelated edits first. Transfer source,
   UI assets, tests and the Pi package list. Leave desktop environments
   and packaged apps on the host.
3. In the [Pi SSH session](../../docs/development.md#run-on-the-pi),
   use the Pi system packages and Python. Stop any running LeñaOS service
   before a foreground EGLFS launch. Run the demo as the normal SSH user.
4. For an explicit startup request, follow the [boot guide](../../docs/development.md#start-on-boot).
   Check the service checkout separately from the demo directory.
   Stop any foreground copy before starting the service. Verify the unit
   is enabled and active.
5. Report transfer, smoke test, launch and physical observations separately.
   Record a reboot test only if observed. Use Ctrl+C to stop a temporary
   launch and restore a previously running service unless asked otherwise.
