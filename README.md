# THIRD-SpacE

3D single-player story-driven action-adventure foundations.

## What's here
1. **Cursor Skill** — `.cursor/skills/aaa-3d-story-game-development/` (Prompt 1 research + architecture guidance)
2. **Focus Thread** — Godot 4 vertical slice of a precision combat skill (Prompt 2)

## Requirements
- Godot **4.4+** (`godot4` on PATH) for the game project
- Python **3.10+** for headless unit tests

## Run tests
```bash
cd scripts && python3 test_focus_thread.py
```

## Run the game
```bash
godot4 --path game
```
Controls: **Q** activate Focus Thread, **LMB** charge, **RMB** cancel, **F3** debug.

## Docs
- Skill overview: `docs/AAA_GAME_SKILL_README.md`
- Focus Thread: `docs/FOCUS_THREAD_*.md`
- Research corpus: `research/`
