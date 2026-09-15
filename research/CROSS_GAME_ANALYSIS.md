# Cross-Game Analysis — Recurring Systems Patterns

**Scope:** Patterns recurring across `research/GAME_DATABASE.md` (100+ titles).
**Rule:** Prefer general industry patterns; do not invent proprietary specifics.

## Character & player agency
- Locomotion, combat verbs, and interaction prompts as separate modules.
- Signature fantasy verb as identity, not a god object.
- Companions assist without stealing agency unless designed to.

## Combat
- Resource gating (stamina / posture / Focus / style) creates decisions.
- Timing windows need telegraphs + tunable forgiveness (a11y).
- Stealth / ranged / melee as optional paths sharing feedback services.
- Weak-point / contextual precision actions reward observation.

## Stealth
- Suspicion, body discovery, light/noise as systemic state.
- Vision cones + last-known-position search as reusable AI blocks.

## Traversal
- Ability-gated movement doubles as progression and combat repositioning.
- Share animation contracts with combat to avoid dual controllers.

## Animation
- Layered locomotion + upper-body combat overlays.
- Hit reactions / stagger as data profiles.
- AI requests intents through body/anim layers (public layered-AI literature).

## AI
- Perception → decision (BT / utility / GOAP / HTN) → actuators.
- Utility/GOAP for strategy; BT/FSM for execution.
- Spatial queries + registration beat full-world scans.

## World & narrative
- Hub / region / mission pacing sandwiches.
- Environmental storytelling via props + audio logs.
- Streaming + LOD as first-class architecture.

## Quests & dialogue
- Data-driven graphs; runtime state separate from content.
- Event buses decouple quest progress from combat/UI.
- Dialogue service with interruption rules for combat/cinematics.

## Camera
- Follow with collision + combat framing modes.
- Skill/aim modes reweight assist + FOV; restore on cancel.
- Shake/sway/blur toggles independent of difficulty.

## Save / progression
- Persist unlocks, inventory, world flags, a11y settings.
- Never persist ephemeral cursor/VFX/runtime skill state.
- Versioned schemas with migrations.

## Performance & production
- Profile before optimizing; NPC simulation tiers.
- Content pipelines over hard-coded balance.
- Debug overlays for combat timing, AI, streaming.

## Accessibility (cross-cutting)
- Remap, hold-vs-toggle, aim/timing assists, redundant cues, reduced motion.
- Public exemplars: Xbox XAG 107; GoW Ragnarök a11y posts; SpecialEffect DevKit.

## Skill implications
- Inspect before inventing managers.
- Interfaces + events over singletons.
- Decision framework blocks AAA-for-its-own-sake.
