---
# qou-qkev
$schema: bean/1.0.0
title: 'Prove or refute the LR-weighted peel recursion cv(A+1) = w(A) cv(A) for the atomic-braid character (conj:operator-valued-combiner-convergence)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:36:42Z
updated_at: 2026-12-23T00:36:00Z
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

## 2026-12-22 — owner chose tr_M for cv(A); structural finding before any new preregistration
Owner card 11:01:22Z, option "Use the Markov trace tr_M". The pipeline word (canonical_braid_crossings.atom_canonical_crossings) joins nucleon k to k+1 by ONE weighted crossing on generator 3k-1 (ctype averaged_weighted / sigma), not by the double braiding of a whole nucleon around the rest. A single crossing T_{3A-1} does not commute with H_{3A-3} (x) H_3 and does not preserve the components V_xi (x) V_mu of the restriction, so its action is not a function of the LR data (xi, mu, lambda) alone; the old candidate (content-sum eigenvalue) assumed the double braiding. No computation run. Next: owner card on whether to test a full-twist interface variant or keep the recursion open.

## 2026-12-22 — owner: keep open, no test now
Owner card 11:21:10Z, option "Keep open, no test now". Follow-up after PR #14997 merges: restate conj:operator-valued-combiner-convergence with cv(A) := tr_M(beta_atom) (card 11:01:22Z, "Use the Markov trace tr_M") and record the single-crossing finding in the block; no candidate is preregistered until one uses the actual join.

## 2026-12-22 — restated (PR #17549)
After PR #14997 merged, the block was restated with cv(A) := tr_M(beta_atom) and the single-crossing join recorded in its prose; the old candidate weight moved to a status authorNote. Kind stays conjecture; the recursion stays open. PR: https://github.com/litlfred/qou/pull/17549

## 2026-12-22 — route found: corollary of the atom-trace factorisation
main proves tr(W_atom) = prod(z + d_k) * P_p^Z * P_n^N on the Hecke colimit (QOU/MassTheory/AtomTraceFactorisation.lean, tr_atomWord_colimit). So cv(A+1) = (z + d_A) * P_nu(z) * cv(A): the weight is the new bond factor times the new nucleon trace, with no LR data. Lean corollary tr_atomWord_succ / tr_atomWord_succ_colimit / tr_atomWord_telescope on branch claude/project-thread-yo4myo-combiner (8b1f048475d), axioms propext, Classical.choice, Quot.sound. Owner card posted on turning the block into a proposition.

## Closed 2026-12-23
Proved: PR #17735 merged (combiner recursion, operator-valued, Lean, standard axioms).
