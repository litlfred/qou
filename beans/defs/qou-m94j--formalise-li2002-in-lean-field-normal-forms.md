---
# qou-m94j
$schema: bean/1.0.0
title: 'Formalise li2002 in Lean (prop:field-normal-forms, provedIn)'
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

`prop:field-normal-forms` (`folio/leitner2005-formal-groups/groebner-shirshov-bases/field-normal-forms.ts`) is provedIn **li2002**: Ch. 2, §2.3, Thm. 3.1.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.

## Done when

Lean proves the statement li2002 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `leitner2005:GroebnerShirshov.isCompl_remainderModule`, block note 2026-12-04: "for every subspace I of an algebra with a well-ordered monomial basis, A = I + O(I) and A/I = O(I)".
