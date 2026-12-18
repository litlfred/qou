---
# qou-re46
$schema: bean/1.0.0
title: 'Formalise Sym²(V_1) ≅ V_0 ⊕ V_2 for SU(2) in Lean (prop:sym2-adjoint-traceless-spin-two, provedIn fulton-harris1991)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:47Z
updated_at: 2026-12-15T15:30:00Z
parent: qou-pcit
---

prop:sym2-adjoint-traceless-spin-two is case (c): provedIn fulton-harris1991 Lecture 11 §11.2. Its lean.ref QOU.Eightfold.Sym2AdjointSpinTwo.adjoint_sym2_traceless_is_spin_two checks the spin labels on an index model that encodes the decomposition as a definition; it is a wrapper.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/quantum-observable-universes/sym2-adjoint-traceless-spin-two.

## Done when

Lean proves the decomposition of Sym² of the 3-dimensional irreducible sl_2-module into the trivial and 5-dimensional irreducibles (weight multiset argument); lean.ref points at it.


2026-12-15: Sl2Mod.sym2_adjoint_iso (MathlibExt/Sl2SymSquareSpinOne.lean) proves Sym²(V(2)) ≅ V(0) ⊕ V(4) as sl₂-modules over any commutative ring with 6 a unit; lean.ref repointed. PR litlfred/qou#14789 (issue #14780), handed to the merge steward. Complete when it merges.
2026-12-15: PR #14789 merged.
