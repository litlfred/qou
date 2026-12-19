# Retired to the Recycle Bin: deprecated/witnesses

Rows are appended by scripts/retire-to-fsh-guts.sh. Each file below is byte-identical to the source commit named in its row. Nothing here is rendered or validated; it is kept so it stays addressable.

| Date | Original path | Source commit | Reason | Owner words | Status |
|---|---|---|---|---|---|
| 2026-12-19 | `computations/canonical-with-proper-tower.witness.json` | eab6f72e6 | qou-0gqn: does not reproduce (E_0 calibration sits near a Faddeev Phi_q pole, see probes/tower_e0_pole_conditioning_probe.py); nothing loads it. Producer canonical_tower.py stays: it is a live library imported by ocneanu_weights, kahler_lift, canonical_plus_multibrane and two probes. | Retire anything unless it's potentially useful (owner, 2026-12-06) | kept |
