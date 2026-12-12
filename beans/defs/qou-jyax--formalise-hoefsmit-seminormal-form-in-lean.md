---
# qou-jyax
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:hoefsmit-seminormal-form (provedIn hoefsmit1974)'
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

Block `prop:hoefsmit-seminormal-form` (folio/quantum-observable-universe/braids-and-knots/hoefsmit-seminormal-form.ts) is provedIn `hoefsmit1974` (Ch. 2, Thm. 2.2.14 (seminormal matrix representation of Iwahori–Hecke algebras of type A on standard Young tableaux; see also wenzl1988, §2)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-jyax"]`.

The block's lean.ref today is `qou:QOU.BraidsAndKnots.hoefsmit_seminormal_form`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.
