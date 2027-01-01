---
# qou-a026
$schema: bean/1.0.0
title: 'Conjecture: one-sided vertex weight equals the Hilbert series of Sym(V_2) at t = -o'
status: completed
type: task
priority: normal
tags:
    - result-completeness
created_at: 2026-12-08T00:28:49Z
updated_at: 2026-12-27T16:01:20Z
parent: qou-u3jb
---

Block conj:hilbert-series-vertex-weight. Would prove it: derive the one-sided weak-vertex weight w(o) as a formal series from its categorical definition and show its coefficients are (-1)^n [n+1]_q, i.e. construct an instance of the Lean class HilbertSeriesVertexWeight from the definition rather than assuming coeff_weight. Would refute it: a coefficient of the derived weight that differs from (-1)^n [n+1]_q. No measured value may be used to decide it.



## 2026-12-27 09:43Z claimed
Claimed by 'Derive shell closures and magic numbers'.



## 2026-12-27 09:54Z refuted for the weight the paper defines
The conjecture never uses def:vertex-factor, which is uniform weight over Gibbs weight per leg. That gives (1+o)⁻² for the one-sided pair.
Coefficients: with u legs up and d down, the coefficient of o is the integer d − u, where the conjecture needs −[2]_q. For the pair all coefficients are (−1)ⁿ(n+1), so agreement forces (q−1)² = 0. Compared as values, with [2]o = h inserted, they agree only if q² = 1.
Other finite definitions: no polynomial in q over powers of 2, q, [2], [3], [4], [5] equals 1/(1+h+o²), so no trace of a finite braid expression with such coefficients gives it; only an infinite sum over strand number can. HqMarkovTowerPremises has one, but its premise is still underived. If 'one-sided weight' is meant as a new undefined quantity, the conjecture has no content to decide.
Lean: QOU/Nuclear/VertexFactorNotHilbertSeries. Note: docs/audits/2026-12-27-vertex-factor-hilbert-series.md. Commit 723d196ff0 (batch 2); bundle /mnt/project-files/hilbert-series-vertex-2026-12-27/batch2.bundle. Proposal on the text-fix owner card: retire the conjecture and keep its proved items as a proposition. Keep this bean open.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
