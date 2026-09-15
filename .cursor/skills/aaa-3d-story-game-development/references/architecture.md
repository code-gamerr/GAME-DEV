# Architecture

## Goals
Composable systems, explicit boundaries, data-driven tuning, testable pure logic.

## Layers
1. Content data — skill defs, timing profiles, upgrades
2. Domain services — Focus resource, targeting, progression, save
3. Actor components — ability driver, focus-target providers
4. Presentation — UI/audio/VFX/camera via events only
5. Debug — overlays feature-flagged out of shipping

## Patterns
Composition over deep inheritance. Event/signal bus for cross-cutting. Skill runtime as state machine. Register targetables; query spatially.

## Integration
Extend existing ability systems. If none, thin Ability interface + one Focus skill.
