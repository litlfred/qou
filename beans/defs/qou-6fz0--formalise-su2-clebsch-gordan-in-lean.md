---
# qou-6fz0
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:su2-clebsch-gordan (provedIn fulton-harris1991)'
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

Block `prop:su2-clebsch-gordan` (folio/quantum-observable-universe/quantum-observable-universes/su2-clebsch-gordan.ts) is provedIn `fulton-harris1991` (Lecture 11, §11.2). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-6fz0"]`.

The block has no lean.ref yet.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

2026-12-12 partial result: QOU/Braiding/Sl2CharacterClebschGordan.lean (sorry-free; axioms propext, Classical.choice, Quot.sound; lean-direct exit 0): Weyl numerator and `clebsch_gordan`, χ_m χ_{m+d} = Σ_{j≤m} χ_{2m+d-2j} over LaurentPolynomial ℤ. Still open: the representation isomorphism and the Sym²/Λ² parity placement; bean stays todo.
