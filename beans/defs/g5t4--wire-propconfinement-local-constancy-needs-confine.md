---
# g5t4
$schema: bean/1.0.0
title: 'Wire prop:confinement-local-constancy: needs confinement-level topology + shadow-price continuity formalization'
status: completed
type: task
priority: low
tags:
    - blocked-domain
    - reorg-2026-10-04
    - compute-wiring
created_at: 2026-07-06T04:31:27Z
updated_at: 2026-11-29T10:26:05Z
parent: qou-6qbv
---

Blocked: closing it requires formalizing the confinement-level definition over the base-ring topology + continuity of the u_lambda(q) shadow prices (per prop:phase-boundary-variety). Do not fabricate a probe or add a trivializing hypothesis.

- **Round 54 update (in-progress):** De-vacuified in PR `litlfred/qou#8243` (HEAD `1495a97d0656036c5fc7c664284a44d77939041e`), verified with Lean 4.24.0 (`0` `sorry`, `0` vacuity hits) and 80-dps `mpmath` witness.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22 closed: already on main
Thread "Work the backlog, lane 1 of 3 (evening)". Both missing pieces are proved on main, with no sorry:
- `knots-particles-confinement/confinement-local-constancy.lean`, theorem `ConfinementLocalConstancy (u comp : ι → ℝ → ℝ) (Q : Set ℝ) (hQ : IsOpen Q) …`: the level is defined (`levelAt`) and is locally constant on Q minus the phase boundary and the zero set of the block components.
- `climax-volume-mass/shadow-price-continuity.lean`, theorem `ShadowPriceContinuity`: continuity of the shadow prices, which that theorem takes as a hypothesis on u.
Follow-up in qou-31mb: for a braid or atom word no block component ever vanishes, because the word is a unit, so the zero set is empty and the level depends only on the strand number and q.
