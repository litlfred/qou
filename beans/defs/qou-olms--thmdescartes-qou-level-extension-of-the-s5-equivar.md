---
# qou-olms
$schema: bean/1.0.0
title: 'thm:descartes: QOU-level extension of the S5-equivariant base isomorphism'
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:47Z
updated_at: 2026-12-27T23:41:31Z
parent: qou-uisz
---

thm:descartes is restated for universes whose base curve carries a faithful S5-action, with S5-equivariant morphisms; on base curves existence and uniqueness are proved. Missing: extend the unique equivariant iso Σ → Σ_4 to an Euler-characteristic-preserving QOU morphism, and show any two QOU morphisms over it coincide (Tannaka-Krein gives only up-to-isomorphism). Also reread descent-to-zero, universality-general, terminal-morphism-brings, archimedean-calabi-yau and the descartes Lean sibling for statements about arbitrary genus-4 Descartes universes.

From the narrative-proof owner-items pass, 2026-11-29.



## 2026-12-27 21:48Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-27 23:42Z: litlfred/qou#21059 merged
Item 2 of thm:descartes, that each isomorphism lifts to exactly one QOU map, was false. The lifts are now classified in Lean over a commutative ring in which q²−1 is a unit (preservesFundamental_iff). The theorem now says terminal up to gauge equivalence, and not terminal without it. The example, the universality remark, the descent citation and three other mentions are corrected. Split off: the Bring QOU exists as an object (qou-new, below), and universes whose Hopf algebra is not O_q(SU(2)).
