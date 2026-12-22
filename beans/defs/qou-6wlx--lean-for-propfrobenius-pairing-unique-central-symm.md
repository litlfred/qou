---
# qou-6wlx
$schema: bean/1.0.0
title: 'Lean for prop:frobenius-pairing-unique, central symmetric case'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:51Z
updated_at: 2026-12-22T10:12:41Z
parent: qou-uisz
---

prop:frobenius-pairing-unique now assumes tau(A) f.g. projective and central and the two forms symmetric; the Lean frobeniusForm_unique_of_schur proves only the case A simple object / unit simple (which forces A ~ 1). Formalise the central symmetric case over generic CommRing R: lambda_2 = lambda_1(a .) with a central, hence scalar.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T10:12Z thread "Drain the exposition backlog lane"

Settled on main. `QOU.frobeniusForm_unique_central_symmetric` proves the central symmetric case over a commutative ring (λ₂ = c·λ₁, c a unit), and `QOU.frobenius_pairing_unique` (the lean.ref) adds the faithful-τ clause.

Read on main at 11ee557d6c; not recompiled here.
