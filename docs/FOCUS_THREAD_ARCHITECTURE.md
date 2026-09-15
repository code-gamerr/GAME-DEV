# Focus Thread — Architecture

## Engine choice
**Godot 4.4 (GDScript)** — empty seed repo; chosen for headless/CI-friendly runs without proprietary licenses. Documented in `FOCUS_THREAD_DECISIONS.md`.

## Skill load (Prompt 1)
Loaded `.cursor/skills/aaa-3d-story-game-development/SKILL.md` + combat/architecture/testing references. Principles applied: inspect-first, data-driven tuning, composition, event decoupling, no per-frame world scans, a11y as architecture.

## Layers
1. **Data** (`game/focus_thread/data/`) — SkillDefinition, TimingProfile, UpgradeDefinition, AccessibilitySettings, FocusResult
2. **Services (autoloads)** — FocusResourceService, ProgressionService, AccessibilityService, SaveService, FocusTargetRegistry, EventBus
3. **Core** — FocusThreadAbility (explicit state machine), FocusTargeting, FocusTargetable
4. **Presentation** — FocusFeedbackController (UI/audio via events only)
5. **Debug** — FocusDebugOverlay (dev toggle)
6. **Reference tests** — `scripts/focus_thread_logic.py` + `scripts/test_focus_thread.py` (CI-safe mirror of rules)

## State machine
`IDLE → ACQUIRING → LOCKED → CHARGING → RESOLVING → COOLDOWN → IDLE`  
Cancel from ACQUIRING/LOCKED refunds Focus. Interrupt during CHARGING keeps cost.

## Targeting
Candidates from `FocusTargetRegistry` (registration, not full tree scan). Score = priority − screen distance − world distance; LoS ray optional.

## Save
Persists unlocks, XP, Focus pool, a11y settings. **Never** serializes cursor/charge/ephemeral VFX state.
