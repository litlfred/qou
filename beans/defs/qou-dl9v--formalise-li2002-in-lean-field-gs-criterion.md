---
# qou-dl9v
$schema: bean/1.0.0
title: 'Formalise li2002 in Lean (prop:field-gs-criterion, provedIn)'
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

`prop:field-gs-criterion` (`folio/leitner2005-formal-groups/groebner-shirshov-bases/field-gs-criterion.ts`) is provedIn **li2002**: Ch. 2, §2.4, Prop. 4.2.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.

## Done when

Lean proves the statement li2002 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `leitner2005:GroebnerShirshov.isGroebnerBasis_iff_LM_divides_unital`, block note 2026-12-16: "lift Proposition 3.1.6 ring-first to any nontrivial commutative ring k for unital G in I ... Sorry-free".
