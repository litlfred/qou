---
# qou-c74x
$schema: bean/1.0.0
title: 'Prove that the Habiro-expansion value and the Mittag-Leffler residue value of tr_M agree at q_0 (conj:habiro-residue-sum-equivalence)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:38:11Z
updated_at: 2026-12-14T23:46:15Z
parent: b9cj
---

Demoted from prop:habiro-residue-sum-equivalence by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1). The lean.ref names the class HabiroResidueSumEquivalence, which axiomatises the agreement. Not formalised: existence of the finite cyclotomic expansion of the cleared numerator in Z[u], the partial-fraction decomposition over u^e and (u^4+1)^{n-1}, and Habiro-ring membership. It depends on conj:full-pole-structure-mass-trace and conj:gb-residue-spectral-sum.

## Done when

Lean proofs of the two expansions of f_w and of their agreement with f_w(u_0) for q_0 > 0 (both are rewritings of the same rational function, so this should follow once the expansions exist); then the block returns to a proposition.

## Fill-lean 2026-12-11 (qou PR #13687, branch claude/fill-lean-A-2026-12-11)

Proved: habiro_residue_sum_equivalence (finite Habiro expansion with deg a_k <= k, partial fractions, both evaluations equal tr; c = 1).

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main @ba19585. prop:habiro-residue-sum-equivalence is proved in Lean (habiro_residue_sum_equivalence in QOU/MassTheory/MarkovTracePoleStructure.lean, fill-lean wave 2026-12-11); the result-completeness ratchet reports no finding.
