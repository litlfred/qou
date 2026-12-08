---
# qou-vjmw
$schema: bean/1.0.0
title: 'Lean: knot_factor_amphicheiral hypothesis to conjugacy of mirror braid'
status: todo
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:54Z
updated_at: 2026-11-29T16:33:54Z
parent: qou-uisz
---

cor:knot-factor-amphicheiral assumes beta* = w beta w^{-1} and proves a_K = sum_lambda w_lambda chi_lambda(beta)^2/chi_lambda(1)^2. The Lean knot_factor_amphicheiral instead assumes that the mirror flips the sign of the alternating-block character and proves a_K = 1 - w_alt(1 + r_alt^2). The two hypotheses are compatible only if the alternating character vanishes. Replace the Lean hypothesis with conjugacy (chi_lambda(beta*) = chi_lambda(beta) for all lambda, via trace cyclicity) and prove the sum-of-squares form; re-read the computation probe against it. If the owner instead intends the sign-flip reading, restate the corollary.

From the narrative-proof owner-items pass, 2026-11-29.
