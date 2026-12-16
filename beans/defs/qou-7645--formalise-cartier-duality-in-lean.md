---
# qou-7645
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:cartier-duality (provedIn dieudonne1973)'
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

Block `prop:cartier-duality` (folio/leitner2005-formal-groups/formal-groups/cartier-duality.ts) is provedIn `dieudonne1973` (Ch. I, §2, no. 13 (I.2.13)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-7645"]`.

The block's lean.ref today is `qou:QOU.FormalGroups.cartier`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.
