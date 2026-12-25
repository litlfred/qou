---
# qou-zyed
$schema: bean/1.0.0
title: 'Prove or refute that Frobenius self-duality of (TL_n(q), tau) makes tau-extraction produce LP-dual variables (conj:frobenius-self-duality-forces-lp-dual-extraction)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:22:19Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
---

Demoted from prop:frobenius-self-duality-forces-lp-dual-extraction by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1). The lean.ref names a structure that takes the trace and the pairing as data. Not formalised: the radical I_n of the Markov trace is the sum of the blocks with three or more rows at z = q^3/(q^2+1); H_n/I_n = TL_n(q); the descended pairing is non-degenerate on TL_n(q) over R; and the LP strong-duality reading of Obs_tau as shadow prices.

## Done when

Lean proofs of: the radical description, H_n/I_n = TL_n(q), non-degeneracy of the descended trace pairing (over a field or with the ring stated), and a precise statement of the shadow-price extraction with its proof; or a counterexample and retirement to fsh-guts with the owner consent.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).

## Fill-lean 2026-12-11 (qou PR #13688, branch claude/fill-lean-B1-2026-12-11)

Radical, H/rad = TL, non-degeneracy and Obs_tau: TL = TL^* proved: prop:markov-quotient-frobenius-self-duality, Lean markov_quotient_frobenius_self_duality. Remaining: a precise LP on TL_n with order and strong-duality hypotheses, and the shadow-price identification.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: mass, binding and molecule conjectures (card G2).

## Fill-lean 2026-12-25 (qou PR #19511, branch claude/fill-lean-W8-2026-12-25)

Proved as prop:frobenius-self-duality-forces-lp-dual-extraction: general LP on TL_{n+1}(q+q^-1) over R (cost Theta, priced constraints a_i, polyhedral order cone from b_j, target N). Under feasibility and boundedness: dual on TL, N u0 is the infimum, shadow prices, complementary slackness, dual cone = generated cone, bounded iff dual feasible, trace extraction for orthogonal idempotents. Lean tl_frobenius_lp_dual_extraction, standard axioms. R13 pass. Completed when the PR merges.
