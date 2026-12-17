---
# qou-cphx
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:borromean-markov-trace-closed-form (provedIn murasugi1996)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-17T01:32:18Z
---

Block `prop:borromean-markov-trace-closed-form` (folio/quantum-observable-universe/mass-endomorphism/borromean-markov-trace-closed-form.ts) is provedIn `murasugi1996` (Ch. 10 (Jones polynomial V(B_3, t) = −t⁻³ + 3t⁻² − 2t⁻¹ + 4 − 2t + 3t² − t³ of the Borromean rings; 3-component Markov-trace closure normalisation tr_M = V/[2]_q² in jones1987, §11)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-cphx"]`.

The block's lean.ref today is `qou:QOU.BraidsAndKnots.borromean_markov_trace_closed_form`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-17 — Closed in PR #15323
Ring-first Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`) merged onto `main` in PR `#15323`.
