# AAA Game Development Skill

## What / why
Reusable Cursor Agent Skill at `.cursor/skills/aaa-3d-story-game-development/` that teaches future agents how to architect systems for 3D single-player story-driven action-adventures — without shipping gameplay itself in Prompt 1.

## Research counts
| Artifact | Count / note |
| --- | --- |
| Games logged | `research/GAME_DATABASE.md` (100+ entries; patterns labeled by confidence) |
| Skill repos surveyed | `research/GITHUB_SKILLS_RESEARCH.md` |
| Technical topics | ECS, events, FSM/BT/utility/GOAP, nav, anim, camera, quest/dialogue, save, streaming, profiling |
| Sources | `research/sources.md` |

## Architecture
- `SKILL.md` — intelligence layer
- `references/*.md` — on-demand domain depth
- `research/*` — condensed digests

## How to use
1. Auto-route via description, or `/aaa-3d-story-game-development`.
2. Follow Understand → Inspect → Research → Plan → Design → Implement → Test → Profile → Review → Document.
3. Load only needed reference files.

## Covers / does not cover
Covers architecture through production/a11y patterns listed in references.
Does **not** implement a full game, invent proprietary mechanics, or replace official engine docs.

## How to update
Add sources → update cross-analysis → patch specific references → keep SKILL.md lean → re-check validation scenarios.
