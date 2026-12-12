---
# qou-kd9k
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:spin-labels (provedIn kassel1995)'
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

Block `prop:spin-labels` (folio/quantum-observable-universe/quantum-observable-universes/spin-labels.ts) is provedIn `kassel1995` (Ch. VI (simple U_q(sl(2))-modules, q not a root of unity); Ch. V for q = 1). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-kd9k"]`.

The block's lean.ref today is `qou:QOU.SpinLabels.spin_labels`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.
