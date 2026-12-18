---
# qou-x5pc
$schema: bean/1.0.0
title: '3D tetrahedral α-simplex misses its 5% heavy-nucleus witness check (12C..238U)'
status: completed
type: bug
priority: normal
tags:
    - nuclear
    - witness
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-11T21:45:00Z
---

The `borromean_binding_recompute` witness asserts `simplex_3d_eliminates_heavy_f_nn_blowup`: |B_3d − B_AME|/B_AME < 5% for every A ≥ 12 benchmark. On main (2026-12-11) it fails. The B_3d errors are:

- 12C: +6.70%
- 16O: +8.59%
- 40Ca: +10.82%
- 56Fe: +10.59%
- 120Sn: +10.45%
- 208Pb: +9.77%
- 238U: +10.70%

So the simplex over-binds every heavy benchmark by 7–11%.

The script printed a fixed "6 assertions passed" anyway, which hid the failure. PR #13650 makes the line report the real count. The committed witness was also stale: it was computed before the m_n change of 2026-12-07, which moved m_n by 0.44 MeV.

To close: decide whether the 5% claim is retired (and the assertion relabelled) or the simplex term is revisited. This is an owner call. Do not tune any coefficient to make the check pass (no fitting).

## Resolution (2026-12-11)

Carl tapped "Retire the 5% claim" (owner card, 2026-12-11 21:23Z). The assertion is renamed `simplex_3d_heavy_5pct_claim_refuted` and now records the refutation (computed = 1 when the 5% claim fails). No coefficient was tuned and no production number moved. Done on branch `claude/retire-simplex-5pct-1797024270` (qou PR linked from that branch).
