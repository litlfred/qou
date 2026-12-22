---
# qou-u96i
$schema: bean/1.0.0
title: 'Formalise dieudonne1973 in Lean (prop:cartier-duality, provedIn)'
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

`prop:cartier-duality` (`folio/leitner2005-formal-groups/formal-groups/cartier-duality.ts`) is provedIn **dieudonne1973**: Ch. I, §2, no. 13 (I.2.13).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.FormalGroups.cartier`

## Done when

Lean proves the statement dieudonne1973 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `leitner2005:FormalGroup.CartierDuality.cartierDualityEquivalence`, block note 2026-12-16: "proves the full categorical equivalence ... (adopting settled Erratum E4.12)".
