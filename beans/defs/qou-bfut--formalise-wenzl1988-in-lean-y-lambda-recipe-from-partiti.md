---
# qou-bfut
$schema: bean/1.0.0
title: 'Formalise wenzl1988 in Lean (prop:y-lambda-recipe-from-partition, provedIn)'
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

`prop:y-lambda-recipe-from-partition` (`folio/quantum-observable-universe/mass-theory/y-lambda-recipe-from-partition.ts`) is provedIn **wenzl1988**: Thm. 3.4 and Cor. 3.6 (closed-form Markov trace weights y_λ on H_n(q) at level r via Schur principal specialisation s_λ(1,…,Q^{r-1})/[r]_Q^n; hook-content product in macdonald1995, Ch. I, §3, Ex. 1).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidsAndKnots.y_lambda_recipe_from_partition`

## Done when

Lean proves the statement wenzl1988 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `qou:QOU.BraidsAndKnots.yLambdaRecipe_eq_ocneanuWeight`, block note 2026-12-15: "the recipe value s_{λ,2}(q²)/Z_n equals the Ocneanu weight at z = q³/(q²+1), which is the Markov-trace coefficient by `eq_wtrace_of_markov`". Recipe step 5 (cyclotomic factoring) is an instruction, not a claim; the block note records that it is outside this lean.ref.
