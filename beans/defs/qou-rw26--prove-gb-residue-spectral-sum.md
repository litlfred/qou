---
# qou-rw26
$schema: bean/1.0.0
title: 'Prove the cyclotomic pole structure and residue decomposition of tr_M(T_w) (conj:gb-residue-spectral-sum)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:38:11Z
updated_at: 2026-12-14T23:46:16Z
parent: b9cj
---

Demoted from prop:gb-residue-spectral-sum by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1). The Lean gb_residue_spectral_sum returns a class field of an instance-supplied structure (the claim is assumed), and its shape |tr| + residues even differs from the statement (residues inside the modulus). Not formalised: the Markov trace on H_n at z = q^3/(q^2+1), its pole set {u^4 = -1} with order <= n-1, the partial-fraction decomposition, and the n = 2 simple-pole case.

## Done when

Lean: tr_M(T_w)|_{q=u^2} written as N(u)/(c u^e (u^4+1)^{n-1}) with N in Z[u]; the partial-fraction decomposition over the coprime factors; item 3 for n = 2; then the block returns to a proposition.

## Fill-lean 2026-12-11 (qou PR #13687, branch claude/fill-lean-A-2026-12-11)

Proved: gb_residue_spectral_sum_decomposition (integer partial fractions over u^e and (u^4+1)^m; n = 2 case). Statement reworded to the integer form; the principal-part reading is a paragraph outside the proposition, not formalised.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main @ba19585. prop:gb-residue-spectral-sum is proved in Lean (gb_residue_spectral_sum_decomposition in QOU/MassTheory/MarkovTracePoleStructure.lean, fill-lean wave 2026-12-11); the result-completeness ratchet reports no finding.
