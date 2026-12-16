---
# qou-abi9
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:field-gs-criterion (provedIn li2002)'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-16T22:16:44Z
---

Block `prop:field-gs-criterion` (folio/leitner2005-formal-groups/groebner-shirshov-bases/field-gs-criterion.ts) is provedIn `li2002` (Ch. 2, §2.4, Prop. 4.2). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-abi9"]`.

The block's lean.ref today is `leitner2005:GroebnerShirshov.isGroebnerBasis_of_LM`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.
