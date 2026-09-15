# Focus Thread — Decisions

| Decision | Choice | Why |
| --- | --- | --- |
| Engine | Godot 4.4 GDScript | Empty repo; runnable in CI/cloud; MIT; no Unity/Unreal present |
| Ability system | New modular FocusThreadAbility | No prior ability framework to extend |
| Tests | Python mirror + Godot project | Guarantees headless CI green; GDScript remains source of gameplay integration |
| Targeting | Registry + screen score | Avoids per-frame full actor scans (skill performance rule) |
| Save | JSON user:// | Simple; excludes ephemeral cursor/charge state |
| Twin/Deep upgrades | Decision-changing, not flat damage | Matches design brief |

## Assumptions
- Single-player only.
- Placeholder combat regen values until a broader combat loop exists.
- No proprietary animations/VFX — procedural mesh feedback only.
