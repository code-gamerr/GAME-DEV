# Focus Thread — Tuning Log

## Pass 1 — Functional correctness
- Cost 30 / CD 8 / min charge 0.6 verified via unit tests.
- Cancel-before-charge refunds full cost.
- Cooldown blocks re-activation.

## Pass 2 — Feel / responsiveness
- Perfect window 0.85–1.05s (0.2s wide) — readable under time_scale 0.35.
- Soft snap 0.35 default — assists without sticky lock.
- Time-scale blend respects reduced_time_compression (lerp toward 1.0).

## Pass 3 — Balance / a11y / readability
- Echo Thread refund 12+10=22 on perfect → economy supports occasional use without spam (CD still 8s).
- Forgiving scale 1.35 / Very Forgiving 1.75 / Auto Perfect forces perfect once past perfect_start.
- Poor multiplier 0.6 (within 0.5–0.7 band).

## Open follow-ups
- Playtest camera fight vs cursor in full third-person level.
- Twin Thread chain radius feel with >2 enemies.
