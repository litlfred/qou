---
# qou-qkev
$schema: bean/1.0.0
title: 'Prove or refute the LR-weighted peel recursion cv(A+1) = w(A) cv(A) for the atomic-braid character (conj:operator-valued-combiner-convergence)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:36:42Z
updated_at: 2026-12-22T11:05:00Z
parent: b9cj
---

Demoted from prop:operator-valued-combiner-convergence by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1). The Lean takes the boxed recursion as the class field WenzlAOperator.branching_recursion and unwinds it by induction, so the hypothesis is the conclusion. Nothing defines cv(A) as the character of the atomic braid in H_{3A}(q) or w(A) as a Littlewood-Richardson weight, and the cited papers do not prove this recursion.

## Done when

Definitions of cv(A) = chi^lambda(beta_atom) in H_{3A}(q) and of the LR peel weight w(A), and a Lean proof (or counterexample) of cv(A+1) = w(A) cv(A) for A >= 2; then the block returns to a proposition.

## Fill-lean 2026-12-11 (qou PR #13689, branch claude/fill-lean-B2-2026-12-11)

RESEARCH, statement ill-posed: w(A) and lambda(A) are undefined; w(A) as a ratio makes it a tautology; def:atomic-braid lives in H_{A+Z}, not H_{3A}. Needs owner definitions of lambda(A), the peel interface and w(A) in Z[q^{+-1}]; then A = 2 -> 3 is a finite check.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: mass, binding and molecule conjectures (card G2).


## 2026-12-22 — claimed (thread "Define and report the T3 braid conjectures", https://claude.ai/code/session_01Qmmkt5Dgq3NpRHtuBw3sdw)
Running the preregistered test in computations/probes/peel_weight_combiner/PREREGISTRATION.md (PR #14997 branch claude/project-thread-yo4myo-mass), exact over Q(q), A = 2 and 3; A = 4 only if H_12 is tractable.

## 2026-12-22 — preregistered run stopped at step one
No level-A partition lambda_A is recorded: the pipeline (canonical_tr_m_via_branching.py) sums y_lambda chi^lambda over every lambda of 3A, so cv(A) is undefined and nothing was computed. Record: computations/probes/peel_weight_combiner/RESULT.md (PR #14997). Waiting on the owner card "Define cv(A) in the combiner conjecture" (tr_M, one partition, or retire). Claim released.
