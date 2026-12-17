---
# qou-saiv
$schema: bean/1.0.0
title: 'Formalise the quasitriangular Yang–Baxter equation and the braid representation on tensor powers in Lean (prop:r-matrix-braiding-structure, provedIn kassel1995)'
status: in-progress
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

- 2026-12-15: PR #14856 (issue #14855): Quasitriangular.yang_baxter (YBE from the axioms, any commutative ring) and braid_relation (Ř braid relation on V⊗V⊗V for any representation). Still open: general-n bookkeeping on V^{⊗n}. Block lean.ref re-pointed.

## Log
- 2026-12-15: merged in #14856 (QuasitriangularYangBaxter.lean: yang_baxter and braid_relation on V⊗V⊗V; lean.ref wired). Still open: the braid relation on V^{⊗n} for general n.
