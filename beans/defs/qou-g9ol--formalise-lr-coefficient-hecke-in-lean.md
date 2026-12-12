---
# qou-g9ol
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:lr-coefficient-hecke (provedIn macdonald1995)'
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

Block `prop:lr-coefficient-hecke` (folio/quantum-observable-universe/mass-theory/lr-coefficient-hecke.ts) is provedIn `macdonald1995` (Ch. I, §9 (Littlewood–Richardson rule and Yamanouchi skew-tableau count); q-invariance of parabolic restriction multiplicities for semisimple H_n(q) via Tits's deformation theorem in geckpfeiffer2000, Ch. 7). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-g9ol"]`.

The block's lean.ref today is `qou:QOU.BraidKnot.LRCoefficientHecke`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.
