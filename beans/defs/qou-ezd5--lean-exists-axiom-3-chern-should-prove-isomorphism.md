---
# qou-ezd5
$schema: bean/1.0.0
title: 'Lean: exists_axiom_3_chern should prove isomorphism invariance, not name the conclusion'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:48Z
updated_at: 2026-12-22T10:12:41Z
parent: qou-uisz
---

lem:qou-exists-axiom-3 now states: given τ(Ad A) ≅ Ad P, c_i(Ad A) = c_i(Ad P) for i = 1,2. QOU.Core.exists_axiom_3_chern only names c_1 = c_2 = 0 as a proposition. Restate as invariance of the Chern data under the realisation isomorphism, over generic R where possible.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T10:12Z thread "Drain the exposition backlog lane"

Settled on main. `Axiom3.exists_axiom_3_chern` (quantum-observable-universes/qou-exists-axiom-3.lean:27, the lean.ref) proves, for any isomorphism-invariant c and an isomorphism τ(Ad A) ≅ Ad P, that c(Ad A) = c(Ad P) and that one vanishes iff the other does. No ground ring is assumed.

Read on main at 11ee557d6c; not recompiled here.
