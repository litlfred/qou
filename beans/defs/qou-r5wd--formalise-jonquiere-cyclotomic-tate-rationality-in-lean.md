---
# qou-r5wd
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:jonquiere-cyclotomic-tate-rationality (provedIn lewin1981)'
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

Block `prop:jonquiere-cyclotomic-tate-rationality` (folio/quantum-observable-universe/mass-theory/jonquiere-cyclotomic-tate-rationality.ts) is provedIn `lewin1981` (Jonquière's inversion relation for Li_n(z), evaluated at z = ζ_K). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-r5wd"]`.

The block's lean.ref today is `qou:QOU.BraidKnot.JonquiereCyclotomicTateRationality.jonquiere_tate_rationality`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"), measured on main 9676a20141: done. lean.ref `JonquiereCyclotomicTateRationalityReal.jonquiere_tate_rationality_complex` proves the displayed inversion formula over C for n >= 2, K >= 2, standard axioms only. The regulator remark in the block is a reading of the formula, not part of the cited result. Closing.
