---
# qou-kg13
$schema: bean/1.0.0
title: 'Formalise wenzl1988 in Lean (prop:wedderburn-trace-identity, provedIn)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-21T22:40:00Z
parent: qou-pcit
---

`prop:wedderburn-trace-identity` (`folio/quantum-observable-universe/mass-theory/wedderburn-trace-identity.ts`) is provedIn **wenzl1988**: §2–§3, Thm. 3.4 (Wedderburn decomposition tr_M = Σ_{λ⊢n} y_λ χ^λ of the normalised Markov trace on semisimple H_n(q), giving 1 = tr_M(1) = Σ_{λ⊢n} d_λ y_λ(q); see also jones1987, §5).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidsAndKnots.PlancherelViaRecipe.plancherel_via_recipe`
- Block caveat: The Lean declaration plancherel_via_recipe proves the normalisation of the recipe weights s_i/Z for arbitrary data and the existence of a block with d_λy_λ ≠ 0; the identity Σ_λ d_λ y_λ(q) = 1 for the Markov-trace weights of H_n(R, q) is a field of PlancherelViaRecipeContext and is not derived.

## Done when

Lean proves the statement wenzl1988 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `qou:QOU.EightfoldWay.wedderburn_markov_trace_normalisation_finite_ring`, block note 2026-12-16: "formalises Wenzl's Wedderburn Markov-trace normalisation at Stage T2 over any `[CommRing R]` ... closing the finite-n unit gap noted on 2026-12-15".
