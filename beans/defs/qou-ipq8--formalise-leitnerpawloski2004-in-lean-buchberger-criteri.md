---
# qou-ipq8
$schema: bean/1.0.0
title: 'Formalise leitnerpawloski2004 in Lean (thm:buchberger-criterion, provedIn)'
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

`thm:buchberger-criterion` (`folio/leitner2005-formal-groups/groebner-shirshov-bases/buchberger.ts`) is provedIn **leitnerpawloski2004**: §2, Thm. 8.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `leitner2005:Leitner2005.DistPresentation.compositionDiamond_of_unit_lc`

## Done when

Lean proves the statement leitnerpawloski2004 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `leitner2005:GroebnerShirshov.buchberger_criterion_unital`, block note 2026-12-16: "prove Theorem 3.1.3 over any commutative ring k for any k-algebra A free on an admissible monomial basis ... Sorry-free".
