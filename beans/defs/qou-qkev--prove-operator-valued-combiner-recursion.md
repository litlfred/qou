---
# qou-qkev
$schema: bean/1.0.0
title: Prove or refute the LR-weighted peel recursion cv(A+1) = w(A) cv(A) for the atomic-braid character (conj:operator-valued-combiner-convergence)
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:36:42Z
updated_at: 2026-12-14T23:39:06Z
parent: b9cj
---

Demoted from prop:operator-valued-combiner-convergence by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1). The Lean takes the boxed recursion as the class field WenzlAOperator.branching_recursion and unwinds it by induction, so the hypothesis is the conclusion. Nothing defines cv(A) as the character of the atomic braid in H_{3A}(q) or w(A) as a Littlewood-Richardson weight, and the cited papers do not prove this recursion.

## Done when

Definitions of cv(A) = chi^lambda(beta_atom) in H_{3A}(q) and of the LR peel weight w(A), and a Lean proof (or counterexample) of cv(A+1) = w(A) cv(A) for A >= 2; then the block returns to a proposition.
