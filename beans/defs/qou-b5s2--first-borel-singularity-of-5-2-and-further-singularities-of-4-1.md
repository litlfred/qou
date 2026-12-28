---
# qou-b5s2
title: First Borel singularity of 5_2, and the further singularities of 4_1, in Lean
status: in-progress
type: task
priority: normal
created_at: 2026-12-28T05:34:55Z
updated_at: 2026-12-28T05:37:53Z
parent: qou-rtxm
---

Follow-on to qou-3jgd (PR #21151). Done: figureEight_borel_singularity, the first singularity of 4_1 with Stokes constant 3. Open: (1) the further singularities of 4_1 and their constants (coefficients of S^+-(q), GGM Conjecture 10); (2) the same theorem for 5_2. Reusable: Complex.CauchyHeine.exists_borel_singularity, Complex.HalfStrip.eq_broken, Complex.CuspGrowth.norm_le_of_axes. Known in the literature: Fantini-Wheeler arXiv 2410.20973 (summability). Not claimed.



## 2026-12-28 05:36Z claimed
Claimed by 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE).

Claimed 2026-12-28 by thread 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE), branch claude/five-two-borel-2026-12-28. Order: first the further singularities of 4_1. Exact relation on Im tau > 0, with E = exp(-V/(2 pi tau)) and qt = e(-1/tau): J0(sqrt(-tau)) = i (alpha(qt) J0 + beta(qt) J_{-1})(sqrt tau), beta = 2 g0 W0 = 1 - 8q - 9q^2 + 18q^3 + 46q^4 ..., alpha - beta = 9q + 3q^2 - 39q^3 - 69q^4 .... Both series agree with the entries of S_+ printed in Fantini-Wheeler arXiv 2410.20973 (quotient 9, 75, 642, ...).
