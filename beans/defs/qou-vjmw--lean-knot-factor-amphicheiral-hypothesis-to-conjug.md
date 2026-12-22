---
# qou-vjmw
$schema: bean/1.0.0
title: 'Lean: knot_factor_amphicheiral hypothesis to conjugacy of mirror braid'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:54Z
updated_at: 2026-12-22T10:12:41Z
parent: qou-uisz
---

cor:knot-factor-amphicheiral assumes beta* = w beta w^{-1} and proves a_K = sum_lambda w_lambda chi_lambda(beta)^2/chi_lambda(1)^2. The Lean knot_factor_amphicheiral instead assumes that the mirror flips the sign of the alternating-block character and proves a_K = 1 - w_alt(1 + r_alt^2). The two hypotheses are compatible only if the alternating character vanishes. Replace the Lean hypothesis with conjugacy (chi_lambda(beta*) = chi_lambda(beta) for all lambda, via trace cyclicity) and prove the sum-of-squares form; re-read the computation probe against it. If the owner instead intends the sign-flip reading, restate the corollary.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T10:12Z thread "Drain the exposition backlog lane"

Settled on main. `QOU.BraidKnot.knot_factor_amphicheiral` (the lean.ref) now assumes β* = wβw⁻¹ and trace characters, and concludes the sum of squares Σ w_λ (χ_λ(β)/χ_λ(1))².

Read on main at 11ee557d6c; not recompiled here.
