# LeñaOS

LeñaOS is a Raspberry Pi smoker monitor. The current 800 × 480 demo uses
simulated readings. Python owns the state and QML draws the interface.

## Where to look

| Task | Read |
| --- | --- |
| Change the UI or temperature logic | [Architecture and Qt bindings](.agents/docs/architecture.md) |
| Check the target board, display or planned probes | [Hardware](.agents/docs/hardware.md) |
| Install dependencies, run locally or troubleshoot the Pi | [Development](.agents/docs/development.md) |
| Check progress or plan the next milestone | [Roadmap](.agents/docs/roadmap.md) |
| Check a change | [Verify skill](.agents/skills/verify/SKILL.md) |
| Transfer the demo and run it over SSH | [Deploy skill](.agents/skills/deploy/SKILL.md) |

## Working agreements

- Inspect the checkout and preserve existing edits. Keep changes small,
  readable and easy to maintain. Add abstractions only when needed.
- Explain important Qt and embedded Linux decisions as you go. Show how
  properties, signals, slots and bindings work together when relevant.
- Keep simulation clearly labeled. Never substitute demo data for a failed probe.
- Run the relevant checks and distinguish desktop results from physical Pi tests.
- Keep personal SSH details out of the repository.
- Get explicit approval before committing or pushing.
