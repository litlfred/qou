---
# qou-377n
$schema: bean/1.0.0
title: 'GAP: self-consistent tower star formula as a quark gap equation (Lambda/f_pi option B)'
status: in-progress
type: task
priority: normal
created_at: 2026-12-13T17:39:31Z
updated_at: 2026-12-22T11:20:21Z
parent: qou-0uga
targets:
    - 'prop:vertex-operator-tower-graph'
---

Follows qou-jpyb (CAL to force scale). Owner 'A B C' 2026-12-13. Scope is in docs/audits/2026-12-13-cal-to-force-scale-map.md §12d (PR 14065). Lean first: (1) the fixed-point map Sigma -> sum_lambda w_lambda (Delta_lambda - Sigma)^-1 over a field; (2) a positive fixed point for the untruncated Bratteli tower over an ordered field; (3) only then, whether it is a dimensionless number comparable with Lambda/f_pi. Hazard: truncating at a finite level n reintroduces the free integer of §12a. Built on prop:vertex-operator-tower-graph. Nothing computed yet.


## 2026-12-14 — steps 1-2 done (PR 14065, commit 439000e63)
TowerGapEquation.lean: selfEnergy (any field); exists_least_fixedPoint (Σp ≤ 1, pivots ≥ 2, untruncated tower, Knaster-Tarski); fixedPoint_unique + iterate_tendsto (pivots ≥ D > 2; truncation at depth k within ((D-1)^-2)^k, so no free integer). lean-direct exit 0, no sorry.
STEP 3 BLOCKED: pivot a + bJ has free (a,b) in the corpus (prop:vertex-operator-tower-graph, kron-tower). Fixing (a,b) by the target would be a fit. Candidate raised to owner: Laplacian pivot (degree = 1 + y_λ/y_μ, lies in (1,2], outside the D ≥ 2 theorem). Audit §12e.


2026-12-14 later: candidate Laplacian pivot 1+p EXCLUDED by proof (laplacian_no_fixedPoint, commit 8503fcff8): no admissible fixed point on a tower branching once below a parent. Step 3 has no structural pivot; stays open.
