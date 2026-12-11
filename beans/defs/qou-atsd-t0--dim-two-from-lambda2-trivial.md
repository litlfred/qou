---
# qou-atsd-t0
$schema: bean/1.0.0
title: 'T0: dim V=2 arithmetic crux — n.choose 2 = 1 -> n = 2 (Lambda^2 V cong 1 nondeg => dim 2), Lean sorry-free'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-atomicity
created_at: 2026-07-25T20:32:48Z
updated_at: 2026-12-04T15:30:00Z
parent: qou-8lxd
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-25 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Progress Note (2026-11-16)
- Formalized T0 `dim V = 2` arithmetic crux (`chooseTwo n = n*(n-1)/2 = 1 <-> n = 2`) sorry-free in `QOU/Eightfold/T29FluxTubeLatticeAndColourDisc.lean` (`chooseTwo_eq_one_iff_eq_two`) + 50-dps probe `t29_flux_tube_lattice_and_colour_disc_probe.py` (PR `litlfred/qou#8168`, head `bca84d0884fa3fb226f06011fff4d42b6b78d003`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-04 — completed (S1, stability epic `qou-5vkl`)
Already on main at `673c10b84`: `QOU/Confinement/AtomicityFromSelfDuality.lean` `dim_two_of_choose_two_eq_one` (`n.choose 2 = 1 → n = 2`), and `QOU/Core/VolumeFormDegree.lean` `degree_two_forces_rank_two`. Both sorry-free. Gap map: `docs/audits/2026-12-04-eightfold-flavour-s1-gap-map.md` ([#11307](https://github.com/litlfred/qou/pull/11307), branch `claude/eightfold-flavour-su3-gmo-2026-12-04`).
