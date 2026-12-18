---
# qou-hqpv
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:wedderburn-trace-identity (provedIn wenzl1988)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-16T22:55:19Z
---

Block `prop:wedderburn-trace-identity` (folio/quantum-observable-universe/mass-theory/wedderburn-trace-identity.ts) is provedIn `wenzl1988` (§2–§3, Thm. 3.4 (Wedderburn decomposition tr_M = Σ_{λ⊢n} y_λ χ^λ of the normalised Markov trace on semisimple H_n(q), giving 1 = tr_M(1) = Σ_{λ⊢n} d_λ y_λ(q); see also jones1987, §5)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-hqpv"]`.

The block's lean.ref today is `qou:QOU.BraidsAndKnots.PlancherelViaRecipe.plancherel_via_recipe`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-16 — Closed in PR #15313
Ring-first Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`) merged onto `main` in PR `#15313`.
