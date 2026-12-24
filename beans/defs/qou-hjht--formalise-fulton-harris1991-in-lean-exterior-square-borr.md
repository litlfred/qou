---
# qou-hjht
$schema: bean/1.0.0
title: 'Formalise fulton-harris1991 in Lean (prop:exterior-square-borromean, provedIn)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-21T22:40:00Z
parent: qou-pcit
---

`prop:exterior-square-borromean` (`folio/quantum-observable-universe/mass-theory/exterior-square-borromean.ts`) is provedIn **fulton-harris1991**: Lecture 4, §4.1, Prop. 4.12 and Ex. 4.6 (exterior powers Λ^k V_{(n-1,1)} of the standard representation of S_n are the hook Specht modules V_{(n-k,1^k)}, giving Λ²(1 ⊕ V_{(9,1)}) ≅ V_{(9,1)} ⊕ V_{(8,1,1)} of dimension 9 + 36 = 45).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.MassTheory.exterior_square_borromean`
- Block caveat: The Lean declaration exterior_square_borromean takes the dimensions 45, 9 and 36 from fields of ExteriorSquareBorromeanContext and checks 45 = 9 + 36; the S_10-decomposition Λ²V_nat ≅ V_(9,1) ⊕ V_(8,1,1) is not formalised.

## Done when

Lean proves the statement fulton-harris1991 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"), measured on main 9676a20141: duplicate of qou-oarv, which is the bean the block tracks. The decomposition, dimensions and irreducibility are proved (`ExteriorSquarePerm.exterior_square_nat_decomposition_S10`); only the partition labels (9,1) and (8,1,1) stay cited, because Mathlib has no Specht modules, and the block note says so. Closing here; the labels stay open in qou-oarv.
