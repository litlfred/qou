---
# qou-cfn3
$schema: bean/1.0.0
title: 'Uniqueness of the infinite-volume SU(3) Gibbs state at strong coupling'
status: completed
type: task
priority: low
tags:
    - sm-8fold-open
created_at: 2026-12-26T16:40:00Z
updated_at: 2026-12-26T22:40:00Z
parent: qou-f2xg
---

`su3_infinite_volume` takes the limit over finite sets of plaquettes, with the links outside free. It does not cover boundary conditions that fix link values. The comparison argument should apply with the same influence matrix.

Done when: every state that satisfies the one-link heat-bath equations agrees with the limit on local observables, for 0 ≤ beta < 2/27, in Lean.

Owner thread: "Prove confinement beyond strong coupling". Note: docs/audits/2026-12-26-confinement-volume-uniform-area-law.md. Rules: no fitting, no measured values, literature first.

- 2026-12-26: proved in Lean, `SU3WilsonAreaLaw.su3_gibbs_state` (existence and uniqueness on local observables), on branch claude/confinement-gibbs-uniqueness-2026-12-26. Complete when merged.

- 2026-12-26: merged with PR 20154 (`su3_gibbs_state`, `HeatBath.exists_gibbs`, `HeatBath.gibbs_unique`). Existence holds at every coupling, uniqueness for 0 ≤ beta < 2/27; the range is extended under qou-cfn2.
