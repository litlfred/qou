---
# qou-hb65
$schema: bean/1.0.0
title: 'Habiro (math/0605314) section 6.2: Proposition 6.5 in Lean, and the wrong locator "Theorem 3.1"'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T22:55:00Z
updated_at: 2026-12-27T22:55:00Z
---

Lane R5-N1 (stabilization milestone), thread "Prove cited quantum-group results in Lean". Issue #17388.

Seven Lean files cite Habiro 2008 "Theorem 3.1" (one "Theorem 4.2") for the cyclotomic expansion of the coloured Jones polynomials. In the source, Theorem 3.1 is the braided Hopf algebra structure of U_q^ev and 4.2 is a proposition on bottom tangles. The expansion is formula (6.5) in Section 6.2, with integrality from Theorems 4.5 and 6.4. The expansion itself is proved on main (`HabiroEveryKnot.cyclotomic_expansion`, bean qou-hbcy).

## Done when
- [ ] formula (6.5) with coefficients in Z[q, 1/q], and Proposition 6.5, in Lean for every knot
- [ ] the wrong references corrected, with an erratum row
- [ ] claim record and tag; audit shows no claim "theorem 3.1" or "theorem 4.2" of this paper

2026-12-27: Proposition 6.5 (`jonesV_congr`) and formula (6.5) (`reduced_expansion`) are proved in `BraidKnotOctonion/HabiroReducedJones.lean`; nine references corrected; audit: proposition 6.5 proved, no claim 3.1 or 4.2 left. Local commit 4830ea689b, same PR as qou-lk41.

2026-12-28: PR #21137, head 0d1edfb371 (DR-3407), handed to the merge steward.

2026-12-28: closed. PR #21137 merged 02:35:22Z (729bc19a6d): Habiro, Proposition 6.5, Hatcher, Proposition 1.12, and the six definitions are on main and listed as proved by the cited-result audit.
