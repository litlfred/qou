---
# qou-wxyt
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result lem:piece-a-specht-character-trace (provedIn jucys1974)'
status: scrapped
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-14T23:46:57Z
parent: qou-pcit
---

Block `lem:piece-a-specht-character-trace` (folio/quantum-observable-universe/mass-theory/piece-a-specht-character-trace.ts) is provedIn `jucys1974` (symmetric polynomials in Jucys–Murphy elements act on S^μ by content symmetric functions (giving Tr_{S^μ}(Σ L_i²) = dim S^μ · Σ_{□∈μ} c(□)²); regular-representation trace via Artin–Wedderburn in sagan2001, Ch. 1–2). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-wxyt"]`.

The block's lean.ref today is `qou:QOU.BraidKnot.PieceA.trace_centralC2_specht_module`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): scrapped as a duplicate. The same block and the same done-when are tracked by qou-9k9a (filed a day earlier under the same epic qou-pcit, with the specific statement to formalise); the work continues there.
