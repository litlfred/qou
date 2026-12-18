---
# qou-ifuw
$schema: bean/1.0.0
title: 'Formalise (I) dagger-invariance and (P) twisted-form positivity of the Markov trace on H_n(q) in Lean'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T15:20:00Z
updated_at: 2026-12-15T16:00:00Z
related: [qou-h0v1]
---

prop:t-beta-markov-frobenius-collapse (folio/quantum-observable-universe/mass-endomorphism/) now states its two hypotheses (owner standing rule 2026-12-11, rule 2; qou PR #13436): (I) tr_M(X†) = tr_M(X) and (P) tr_M(Y Y†) ≥ 0 for the anti-involution † fixing each σ_i. The n = 3 case at z = q³/(q²+1) is proved (prop:markov-gram-star-positive, Lean markov_gram_star_positive: PSD, kernel = antisymmetriser line). For general n, rem:t-beta-markov-frobenius-collapse-context derives (I) and (P) from the orthogonal seminormal form (every σ_i real symmetric, so † is the blockwise transpose, tr_M(XX†) = Σ_λ y_λ‖X_λ‖²_F, y_λ ≥ 0) and identifies the null cone at z = q³/(q²+1) with the blocks of shapes with three or more rows (wenzl1988). None of this is formalised for general n.

## Done when

Lean proves (I) and (P) for H_n(q) over an ordered commutative ring at the Markov parameter (or a Hoefsmit orthogonal model with star = transpose, instantiating QOU.MassTheory.Backing.MarkovGramStarPositive.star_trace_of_model), and the null-cone identification; the remark cites the declarations.

## Fill-lean 2026-12-11 (qou PR #13694, branch claude/fill-lean-F1-2026-12-11)

(I) and (P) for all n are on main (wtrace_dag, wtrace_mul_dag_nonneg) and now cited. The null-cone identification is proved in project files fill-lean-drain-beans-2026-12-11/F1-held-WtraceTwistedNullCone.lean but needs [Field K] (seminormalRep over a field): port to the ring seminormalRepOf before it lands.

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## Fill-lean 2026-12-18 (qou PR #15528, branch claude/fill-lean-W3-2026-12-11)

Null-cone collapse proved in Convention D: prop:t-beta-markov-frobenius-collapse-convention-d, Lean t_beta_collapse_conventionD. Reviews R9 and R11 pass. Completed when #15528 merges.
