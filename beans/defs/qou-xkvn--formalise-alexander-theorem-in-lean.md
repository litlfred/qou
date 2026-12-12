---
# qou-xkvn
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:alexander-theorem (provedIn alexander1923)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-12T01:15:00Z
---

Block `prop:alexander-theorem` (folio/quantum-observable-universe/braids-and-knots/alexander-theorem.ts) is provedIn `alexander1923` (the lemma of the paper; modern account in birman1974, Ch. 2). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-xkvn"]`.

The block's lean.ref today is `qou:QOU.LinkCarrier.AlexanderTheorem`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.
