# Focus Thread — Testing

## Automated (CI / cloud)
```bash
cd scripts
python3 test_focus_thread.py
```
Covers: activation success/block (Focus), cancel refund, timing grades, cooldown, progression gates/save, a11y auto-perfect & snap, Echo refund economy.

## Godot
```bash
godot4 --path game --headless --quit-after 1
# Optional interactive:
godot4 --path game
```
Controls: **Q** activate, **LMB** charge, **RMB** cancel, **F3** debug overlay.

## Acceptance checklist
- [x] Activation / Focus gate / cooldown
- [x] Timing poor/good/perfect
- [x] Cancel refund before charge
- [x] Progression unlock + serialize
- [x] A11y timing + target assist settings
- [ ] Full 3D playtest camera polish (known limitation without art pass)
