---
# qou-gl32
$schema: bean/1.0.0
title: 'G3.2: weight-space decomposition of (R^d)^{⊗n} under the Cartan; Hecke action preserves weights'
status: completed
type: task
priority: normal
tags:
    - quark-state
    - schur-weyl
created_at: 2026-11-15T10:10:00Z
updated_at: 2026-12-22T11:00:00Z
parent: qou-qs0e
---

V_μ = span{e_a : content(a) = μ}, μ ∈ ℕ^d with |μ| = n. Cartan acts on V_μ by q^{μ_j}. Ř preserves content, so ρ(H) preserves each V_μ. E_i maps V_μ to V_{μ+α_i}. Generic CommRing; separating the weights needs q not a root of unity (field).

Owner ruling 2026-11-15 ("G3: add infra"): build the highest-weight theory that Mathlib lacks, in PR-sized pieces.

## 2026-11-15: proved (QuantumGLWeights.lean)

- content and weightProj; Ř preserves content.
- jimbo_commute_weightProj: ρ(H) preserves every V_μ.
- cartan_mul_weightProj: the Cartan acts on V_μ by ∏ c(x)^{μ(x)}.
- weightProj_mul_raiseOp_mul_weightProj: E_i maps V_μ into V_{μ+α_i}.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-qs0e`: old parent `qou-gld3` is not an epic/milestone/feature; re-pointed to its nearest legal ancestor. No change to this bean's scope or status.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22 — claimed (drain round 4; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)

Completed (re-measured on main 2ac0bf91411): the three results are on main, sorry-free, in `lean/BraidKnotOctonion/QuantumGLWeights.lean`: `cartan_mul_weightProj` (line 127, the Cartan acts on V_μ by ∏ c(x)^{μ(x)}), `weightProj_mul_raiseOp_mul_weightProj` (line 183, E_i maps V_μ into V_{μ+α_i}) and `jimbo_commute_weightProj` (line 211, ρ(H) preserves every V_μ; over a field with q ≠ 0). There is a ring-first companion, `QuantumGLWeightsRing.lean`. git grep finds no `sorry` in either file.
