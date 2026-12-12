---
# qou-bfut
$schema: bean/1.0.0
title: 'Formalise wenzl1988 in Lean (prop:y-lambda-recipe-from-partition, provedIn)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-11T14:40:00Z
parent: qou-pcit
---

`prop:y-lambda-recipe-from-partition` (`folio/quantum-observable-universe/mass-theory/y-lambda-recipe-from-partition.ts`) is provedIn **wenzl1988**: Thm. 3.4 and Cor. 3.6 (closed-form Markov trace weights y_λ on H_n(q) at level r via Schur principal specialisation s_λ(1,…,Q^{r-1})/[r]_Q^n; hook-content product in macdonald1995, Ch. I, §3, Ex. 1).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidsAndKnots.y_lambda_recipe_from_partition`

## Done when

Lean proves the statement wenzl1988 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.
