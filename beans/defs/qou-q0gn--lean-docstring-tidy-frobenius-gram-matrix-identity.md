---
# qou-q0gn
$schema: bean/1.0.0
title: 'Lean docstring tidy: frobenius_gram_matrix identity basis and log_lambdaSym_expansion Z>=N'
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:54Z
updated_at: 2026-12-15T12:49:56Z
parent: qou-uisz
---

Docstring-only edits, deferred because no Mathlib cache was available to verify. (1) In the Lean for frobenius_gram_matrix, rename the identity basis element gamma to 1, so it does not collide with the photon gamma = 1 + phi0 sigma0 + phi1 sigma1 + phi01 sigma0 sigma1^-1. (2) In lean/QOU/BraidsAndKnots/eigenvalue_product_expansion.lean, the log_lambdaSym_expansion docstring mentions 'Z >= N' and |Z-N|/2, but the theorem uses signed T and needs no such hypothesis.

From the narrative-proof owner-items pass, 2026-11-29.


2026-12-15 (thread File and reconcile unfiled and exposition beans): PR #14629 (issue #14628), docstring γ → 1, is with the merge steward. The Z≥N half was already fixed on main. Complete this bean on merge.

2026-12-15 13:10Z (thread File and reconcile unfiled and exposition beans): done, PR #14629 merged.
