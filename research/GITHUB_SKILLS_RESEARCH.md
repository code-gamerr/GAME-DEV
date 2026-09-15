# GitHub / Public Agent Skills Survey (Game Development)

**Date:** 2026-09-15  
**Purpose:** Phase 1 survey of existing game-dev / agent skills before authoring `aaa-3d-story-game-development`.  
**Method:** Public GitHub READMEs, Cursor docs, Agent Skills open standard pages. No proprietary game source was copied.

## Cursor / Agent Skills conventions verified (Phase 0)

| Item | Finding | Source |
| --- | --- | --- |
| Location | Project: `.cursor/skills/` or `.agents/skills/`; also `~/.cursor/skills/` global | [cursor.com/docs/skills](https://cursor.com/docs/skills) |
| Structure | Folder containing `SKILL.md`; optional `scripts/`, `references/`, `assets/` | Same |
| Frontmatter | Required `name` (kebab-case, matches folder) + `description` (routing trigger) | Same |
| Progressive load | Discovery uses name/description only; body + references load on demand | Same + agentskills.io ecosystem writeups |
| Interaction with rules | Skills ≠ always-on rules; intelligent apply; `paths` scopes; `disable-model-invocation` for slash-only | Same |
| Preferred layout for this skill | Keep `SKILL.md` as intelligence/workflow layer; put deep domain docs in `references/` | Matches official guidance + surveyed gamedev skill repos |

**Decision:** Use the requested layout under `.cursor/skills/aaa-3d-story-game-development/` with `references/` + condensed `research/`. No material deviation from Cursor convention.

---

## Surveyed repositories

### 1. gamedev-skills/awesome-gamedev-agent-skills

| Field | Notes |
| --- | --- |
| URL | https://github.com/gamedev-skills/awesome-gamedev-agent-skills |
| Purpose | Cross-engine library (~67 skills) + router for Godot/Unity/Unreal/web/Bevy/etc. |
| Structure | `skills/<engine-or-topic>/…/SKILL.md`; docs for format + compatibility |
| Strengths | Portable Agent Skills format; engine routing; breadth; Apache-2.0 |
| Weaknesses | Skills are often engine how-tos, not AAA story-action systems architecture; depth per system varies |
| License | Apache-2.0 |
| Maintenance | Active (2026); high visibility |
| Reusable bits | Progressive disclosure; engine-after-inspect routing; keep SKILL.md lean |

### 2. thedivergentai/GD-Agentic-Skills (gd-agentic-skills)

| Field | Notes |
| --- | --- |
| URL | https://github.com/thedivergentai/gd-agentic-skills |
| Purpose | High-density Godot 4.7+ agent “long-term memory”; many specialized skills + genre blueprints |
| Structure | Many `skills/*/SKILL.md`; orchestrator/master skill pattern |
| Strengths | Godot-specific typed patterns; persona orchestration; production emphasis |
| Weaknesses | Engine-locked; LGPLv3 may constrain some redistribution choices; not engine-agnostic AAA design |
| License | LGPLv3 |
| Maintenance | Active (2026) |
| Reusable bits | “Read skill before inventing”; audited patterns; do not invent engine APIs from memory alone |

### 3. GodotPrompter (e.g. jame581/GodotPrompter, forks)

| Field | Notes |
| --- | --- |
| URL | https://github.com/jame581/GodotPrompter |
| Purpose | Godot 4.x domain skills for agents (architecture, input, physics, AI addons, etc.) |
| Structure | `skills/*/SKILL.md` + validators (token budget ~16KB for SKILL.md) |
| Strengths | Explicit token budget; both GDScript/C#; anti-pattern sections |
| Weaknesses | Godot-only; not narrative AAA systems synthesis |
| License | MIT (as advertised on README) |
| Maintenance | Active forks/versions through 2026 |
| Reusable bits | Enforce lean SKILL.md; put depth in `references/`; validate structure |

### 4. Unity-Technologies/skills

| Field | Notes |
| --- | --- |
| URL | https://github.com/Unity-Technologies/skills |
| Purpose | Official Unity agent skills (e.g. Unity CLI workflows) |
| Structure | Installable skill packages for agent ecosystems |
| Strengths | Vendor-backed; practical tooling |
| Weaknesses | Narrow (CLI/tooling), not gameplay architecture for story AAA |
| License | Other / NOASSERTION (per GitHub metadata at survey time) |
| Maintenance | 2026 activity |
| Reusable bits | Prefer vendor docs for engine CLI; separate tooling skills from design skills |

### 5. maystudios/claude-skills

| Field | Notes |
| --- | --- |
| URL | https://github.com/maystudios/claude-skills |
| Purpose | UE5 / llama.cpp / tooling skills from shipping UE5 work |
| Structure | Per-skill folders with `SKILL.md` + references |
| Strengths | Production-grounded UE5 topics (GAS, PCG mentioned in README) |
| Weaknesses | Engine/tool specific; not cross-genre systems curriculum |
| License | MIT |
| Maintenance | 2026 |
| Reusable bits | Ship skills from real project pain; keep modular folders |

### 6. 0xheycat/isometric-game-skills

| Field | Notes |
| --- | --- |
| URL | https://github.com/0xheycat/isometric-game-skills |
| Purpose | Isometric pipeline skills (grid math, render order, pathfinding, camera) |
| Structure | Router meta-skill + specialized skills |
| Strengths | Clear task routing; focused domain depth |
| Weaknesses | 2D/isometric scope; Cursor install docs may lag native `.cursor/skills/` loading |
| License | Check repo LICENSE before reuse |
| Maintenance | Present on GitHub |
| Reusable bits | Meta-router skill pattern; math/reference separation |

### 7. Firzus/agent-skills

| Field | Notes |
| --- | --- |
| URL | https://github.com/Firzus/agent-skills |
| Purpose | Mixed web + game skills registry |
| Structure | `skills/game/…` categories |
| Strengths | Catalog clarity; multi-agent destinations documented |
| Weaknesses | Game coverage thin vs specialized gamedev repos |
| License | Check repo |
| Maintenance | Present |
| Reusable bits | Category taxonomy; install destination matrix |

---

## Cross-cutting strengths to adopt

1. **Progressive disclosure:** SKILL.md = when/how; `references/` = deep domain.
2. **Concrete descriptions:** Trigger phrases for routing (combat, quests, AI, save, vertical slice).
3. **Inspect project first / engine second:** Avoid Unity/Unreal/Godot assumptions until repo confirms engine.
4. **Token discipline:** Keep SKILL.md under a practical size; push encyclopedic material out.
5. **Anti-patterns section:** Explicit “do not” list reduces god-class / premature AAA architecture.
6. **Router mindset:** Point agents to the *right reference file* for the task.

## Gaps this skill must fill

| Gap in surveyed skills | Our response |
| --- | --- |
| Little synthesis of 3D story-driven action-adventure systems | Genre research + cross-game analysis |
| Engine tutorials dominate over architecture decision frameworks | Decision framework + MUST/SHOULD/OPTIONAL/DO NOT tiers |
| Weak coverage of quest/dialogue/cinematic/save coupling | Dedicated references |
| Accessibility often missing from architecture skills | Production + UI/combat references; Prompt 2 consumes them |
| Risk of copying proprietary patterns as “facts” | Sources file + confidence labels; general patterns only |

## License caution

Do **not** copy skill text or proprietary game code from surveyed repos into this skill. Reuse *ideas about structure* (folders, progressive disclosure, routers). Prefer original wording grounded in public technical literature and general industry patterns.
