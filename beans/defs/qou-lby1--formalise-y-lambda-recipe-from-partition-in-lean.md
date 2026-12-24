---
# qou-lby1
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:y-lambda-recipe-from-partition (provedIn wenzl1988)'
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

Block `prop:y-lambda-recipe-from-partition` (folio/quantum-observable-universe/mass-theory/y-lambda-recipe-from-partition.ts) is provedIn `wenzl1988` (Thm. 3.4 and Cor. 3.6 (closed-form Markov trace weights y_λ on H_n(q) at level r via Schur principal specialisation s_λ(1,…,Q^{r-1})/[r]_Q^n; hook-content product in macdonald1995, Ch. I, §3, Ex. 1)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-lby1"]`.

The block's lean.ref today is `qou:QOU.BraidsAndKnots.y_lambda_recipe_from_partition`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"), measured on main 9676a20141: done. lean.ref `yLambdaRecipe_eq_ocneanuWeight` proves that steps 1 to 4 compute the Markov weight; the two-row cap is `ocneanuWeight_conventionD_eq_zero_of_three_rows` (HeckeTemperleyLieb/OcneanuWeight.lean). Step 5 (factoring over Q(q)) is an algorithm, not a claim of the cited theorem. Closing.
