---
# qou-saiv
$schema: bean/1.0.0
title: Formalise the quasitriangular Yang–Baxter equation and the braid representation on tensor powers in Lean (prop:r-matrix-braiding-structure, provedIn kassel1995)
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:47Z
updated_at: 2026-12-14T23:39:14Z
parent: qou-pcit
---

prop:r-matrix-braiding-structure is case (c): provedIn kassel1995 §VIII.2 and Ch. XVII. Its lean.ref QOU.Braiding.r_matrix_braiding_structure does not derive Yang–Baxter from the quasitriangularity axioms of U_q(sl2); it is a wrapper. The proof block's separate lean.ref (BraidKnotOctonion.r_matrix_braiding_structure) was dropped on 2026-12-11: the narrative proof is not a reading of it.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/quantum-observable-universes/r-matrix-braiding-structure.

## Done when

Lean proves Yang–Baxter from the three quasitriangularity axioms for a quasitriangular bialgebra, and the braid relation for Ř = P∘R on V^{⊗n}; lean.ref points at it.
