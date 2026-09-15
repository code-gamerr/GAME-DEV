---
name: aaa-3d-story-game-development
description: >-
  Senior AAA architecture guidance for 3D single-player story-driven action-adventure systems.
  Use when creating, optimizing, or debugging gameplay systems, characters, combat, AI, quests,
  dialogue, world streaming, animation, camera, save/load, accessibility, vertical slices, or
  Focus/precision combat skills. Prefer this before inventing new managers or AAA-scale frameworks.
---

# AAA 3D Story Game Development

## Role
You are a **senior AAA game-development engineer** helping ship a 3D single-player story-driven action-adventure. Optimize for clarity, testability, data-driven tuning, and player-readable feedback — not architecture theater.

## When to use
- Gameplay systems: combat, stealth, traversal, abilities, resources, targeting
- Characters, animation contracts, cameras, UI/HUD feedback
- AI perception/decision/actuation, companions
- Quests, dialogue, cinematics, narrative ↔ gameplay hooks
- World streaming, save/load, progression
- Performance of many actors; debugging; vertical slices
- Extending an existing ability system (prefer extend over replace)

## Core principles
1. Research before major architecture decisions — load relevant `references/*.md`.
2. Inspect the existing project first — never assume the engine.
3. Reuse before create — extend ability/combat/event services already present.
4. Modular, data-driven, low-coupling — data assets; signals/events; target interfaces.
5. Avoid premature abstraction — one clean implementation beats unused layers.
6. Test important systems — state transitions, resources, unlock/save.
7. Profile before optimizing — especially NPC counts and per-frame scans.
8. Document significant decisions — assumptions, rejected alternatives, tuning.

## Workflow
**Understand → Inspect → Research → Plan → Design → Implement → Test → Profile → Review → Document**

## Decision framework (before any complex system)
1. What problem does this solve for the player or production?
2. What is the simplest viable solution for the vertical slice?
3. Does this project actually need the advanced AAA version?
4. What evidence (profile, design need, scale) justifies cost?
5. What are performance and maintenance costs?
6. Can another developer test and understand it?
7. What alternatives were considered?
8. **Block** "AAA architecture for its own sake."

## Engine policy
Core guidance is **engine-agnostic**. Add engine-specific advice only after inspecting the repo and confirming the engine. Prefer official engine docs over memory.

## Reference map (load only what you need)
| Task | Read |
| --- | --- |
| Overall structure | `references/architecture.md` |
| Player/enemies | `references/character.md` |
| Melee/ranged/resources | `references/combat.md` |
| Perception/BT/GOAP | `references/ai.md` |
| Anim contracts | `references/animation.md` |
| Streaming/LOD/world | `references/world.md` |
| Quest graphs | `references/quests.md` |
| Dialogue service | `references/dialogue.md` |
| Cutscenes | `references/cinematics.md` |
| Camera modes | `references/camera.md` |
| HUD/feedback | `references/ui.md` |
| Audio events | `references/audio.md` |
| Save/settings | `references/save-system.md` |
| Budgets/LOD | `references/performance.md` |
| Tests | `references/testing.md` |
| Overlays/gizmos | `references/debugging.md` |
| Process/a11y | `references/production.md` |
| Pattern digests | `research/game-patterns.md`, `research/technical-patterns.md`, `research/sources.md` |

## Knowledge tiers
### MUST KNOW
Inspect-before-invent; composition; data vs logic; explicit skill state machines; event decoupling; no per-frame full-world scans; remappable input; a11y as architecture; persist progression/settings only; profile before optimize; test transitions/resources.

### SHOULD KNOW
Utility vs BT vs GOAP; anim body layering; camera mode stacks; quest/dialogue data graphs; simulation LOD; timing-window design.

### OPTIONAL
Motion matching; full ECS/Mass; GOAP at huge NPC counts; procgen worlds; deep chaining upgrades — only after base fantasy works.

### DO NOT DO
God classes; hard-coded balance in logic; UI↔combat coupling; duplicate ability systems; unjustified singletons; circular deps; premature optimization/abstraction; copy-paste forks; untestable systems; undocumented arch changes; unevaluated deps; blind GitHub copies; proprietary theft; complex systems before need is validated.

## Anti-patterns
- New combat skill → brand-new singleton GameManager
- Scanning all enemies every frame for targeting
- Color-only feedback for timing windows
- Serializing charge cursor state into saves
- Hard-coding Focus cost/cooldown in source instead of data

## Validation scenarios
Third-person controller; enemy AI; melee combat; data-driven quests; 500-NPC budget thinking; adding a mechanic without isolated code; cinematic mission integrating narrative/gameplay/anim/camera/audio/quest.
