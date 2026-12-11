---
# qou-de2c
$schema: bean/1.0.0
title: 'Formalise geckpfeiffer2000 in Lean (prop:three-parameters-wedderburn, provedIn)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-11T14:40:00Z
parent: qou-pcit
---

`prop:three-parameters-wedderburn` (`folio/quantum-observable-universe/mass-theory/three-parameters-wedderburn.ts`) is provedIn **geckpfeiffer2000**: Ch. 7–8 (Tits's deformation theorem and Wedderburn–Artin decomposition H_n(q) ≅ ⊕_{λ⊢n} M_{f^λ}(K) of split semisimple Iwahori–Hecke algebras, specialised to n = 3: K ⊕ M_2(K) ⊕ K of dimension 1² + 2² + 1² = 6 with dim Z(H_3(q)) = 3).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:HeckeTemperleyLieb.three_parameters_wedderburn`

## Done when

Lean proves the statement geckpfeiffer2000 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.
