# Technical Research

## Architecture
| Approach | Use when | Risk |
| --- | --- | --- |
| ECS / DOD | Many similar entities | Tooling cost; overkill for tiny casts |
| Composition on actors | Most Unity/Godot/Unreal gameplay | Chatty components without events |
| Layered AI/Body/Anim | Complex characters | Indirection without contracts |
| Event bus / signals | Quest/combat/UI fan-out | Event storms; hard causality |

## Decision AI
- FSM: body/anim/simple AI
- Behavior trees: designer-readable execution
- Utility AI: ambient continuous scoring
- GOAP/HTN: multi-step goals; plan infrequently; execute with BT/FSM

## Navigation & perception
- Navmesh + local avoidance; hierarchical paths for large worlds
- Spatial hash / layers for perception — not O(n) scans

## Animation
- Blend trees / state machines; montages for attacks
- Motion matching when budget allows (GDC/SIGGRAPH literature)
- Cull expensive IK offscreen

## Camera
- Mode stack: explore, combat, aim/focus, cinematic
- Time-scale must keep AI/physics/anim consistent

## Quest / dialogue / save
- Graph assets with predicates/effects
- Atomic saves; version + migrate; settings vs campaign slots

## Streaming / LOD
- Grid/volume streaming with hysteresis
- NPC LOD: full → reduced tick → dormant

## Profiling / testing
- Unit-test pure timing/resource/state logic
- Profile markers around targeting and anim notifies
- Prefer official engine docs after inspecting the repo engine
