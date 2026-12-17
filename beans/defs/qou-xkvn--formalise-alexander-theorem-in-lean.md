---
# qou-xkvn
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:alexander-theorem (provedIn alexander1923)'
status: scrapped
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-14T23:46:56Z
parent: qou-pcit
---

Block `prop:alexander-theorem` (folio/quantum-observable-universe/braids-and-knots/alexander-theorem.ts) is provedIn `alexander1923` (the lemma of the paper; modern account in birman1974, Ch. 2). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-xkvn"]`.

The block's lean.ref today is `qou:QOU.LinkCarrier.AlexanderTheorem`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): scrapped as a duplicate. The same block and the same done-when are tracked by qou-twvk (filed a day earlier under the same epic qou-pcit, with the specific statement to formalise); the work continues there.
