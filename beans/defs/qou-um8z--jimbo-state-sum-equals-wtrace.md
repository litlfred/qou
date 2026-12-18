---
# qou-um8z
$schema: bean/1.0.0
title: 'Identify the Jimbo state sum with the convention-D trace wtrace on Hecke K q q⁻¹ n'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T15:50:00Z
updated_at: 2026-12-15T16:00:00Z
related: [qou-h0v1]
---

Filed by the Vol I–II result-completeness drain (owner standing rule 2026-12-11; qou PR #13484). Block: folio/quantum-observable-universe/mass-endomorphism/categorical-mass-markov-framing (rem). Markov invariance is proved on the Jimbo braid carrier (BraidKnotOctonion.JonesNormalisation: jonesFn_conj, jonesFn_peel, jonesFn_peel_neg) but not on the Hecke carrier of categorical_mass_markov. Reviewer nit: cite eq_wtrace_of_markov (MarkovTraceInstance.lean:194) and link thm:hecke-radical-is-tl-kernel in categorical-mass-markov.

## Done when

Lean proves the identification so the invariance lands on the Hecke carrier; the remark cites it.

## Fill-lean 2026-12-11 (qou PR #13694, branch claude/fill-lean-F1-2026-12-11)

Proved on the Hecke carrier for every Markov trace family at convention D over a commutative ring (BraidKnotOctonion/HeckeCarrierMarkovInvariance.lean: heckeJones_markov_invariant, heckeJones_unique); new prop:categorical-mass-markov-framing-invariance.

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").
