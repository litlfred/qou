---
# qou-yczy
$schema: bean/1.0.0
title: 'Probe: numerically test the na-Stokes curvature route to -pi^2/3 (bar-even cosh / bar-odd sinh channel split; -pi^2/3 = -2*(pi^2/6) decomposition against the surface-ordering term).'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-26T12:23:36Z
updated_at: 2026-12-15T12:56:48Z
parent: qou-wp3h
---

## Progress Update (2026-11-16 — PR #8164)
- **PR:** [`litlfred/qou#8164`](https://github.com/litlfred/qou/pull/8164) (`47da262e4f487a8f51de58f3577a63d5b17e6d6a`)
- **Resolution:**
  - Formalized `naStokes_surface_ordering_double_half_plaquette` in `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/BorromeanChiPerRep.lean` (`0` `sorry`) and added the 50+ dps numerical probe `computations/probes/na_stokes_bar_parity_local_bond_probe.py` + `computations/probes/na-stokes-bar-parity-local-bond.witness.json` (`scriptCommitSha: "0460230ed949f9048ab3fee481d3038ba5d0ec59"`), testing the $-\pi^2/3 = -2(\pi^2/6)$ surface-ordering decomposition and bar-even $\cosh(\log q_0) - 1$ / bar-odd $\sinh(\log q_0)$ channel split.
  - Status kept at `in-progress` pending PR #8164 merge and owner verification.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). PR #8164 closed unmerged; probe not on main. Grouped under Theme B (bond saturation, surface and cluster binding).


## 2026-12-15 — milestone drain round 2, manager call (thread "Probe lattice stiffness and anisotropy")
Kept, rescoped: cited by Lean on main (YekutieliTrefoilDiscretization.lean, BorromeanChiPerRep.lean) as remaining input; the probe (PR #8164) never merged. Open as a research item, not a production input. Card C2 option A.
