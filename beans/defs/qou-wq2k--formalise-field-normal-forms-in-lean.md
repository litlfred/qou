---
# qou-wq2k
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:field-normal-forms (provedIn li2002)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-21T22:40:00Z
---

Block `prop:field-normal-forms` (folio/leitner2005-formal-groups/groebner-shirshov-bases/field-normal-forms.ts) is provedIn `li2002` (Ch. 2, §2.3, Thm. 3.1). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-wq2k"]`.

The block's lean.ref today is `leitner2005:GroebnerShirshov.isCompl_remainderModule`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"), measured on main 9676a20141: done. lean.ref `GroebnerShirshov.isCompl_remainderModule` with `quotientEquivRemainder` proves both isomorphisms of Prop. 3.1.5 over a field, for every subspace I (more general than two-sided ideals). Closing.
