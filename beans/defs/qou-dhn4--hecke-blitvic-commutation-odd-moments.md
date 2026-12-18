---
# qou-dhn4
$schema: bean/1.0.0
title: 'Formalise that no scalar μ gives σ_iσ_{i+1} = μσ_{i+1}σ_i in H_3(q)'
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

Filed by the Vol I–II result-completeness drain (owner standing rule 2026-12-11; qou PR #13484). Block: folio/quantum-observable-universe/braids-and-knots/hecke-satisfies-blitvic-commutation-and-odd-moments (rem). The bundled Lean QOU.Observations.hecke_satisfies_blitvic_hypothesis proves the moment formulas and the positivity behind Condition 2(1) only. The failure of Blitvić's commutation relation (10) and the odd-moment remark are argued. Reviewer note: the reading of Blitvić's Condition 2(1) could not be checked online; check against the paper.

## Done when

Lean proves the non-commutation in H_3(q) over a comm ring with the needed unit/nonzero hypotheses; the remark cites it.

## Fill-lean 2026-12-11 (qou PR #13694, branch claude/fill-lean-F1-2026-12-11)

Proved: no_scalar_commutation, far_commute (HeckeTemperleyLieb/HeckeNoScalarCommutation.lean); new prop:hecke-no-scalar-commutation. Still argued: mu = 1 => q_B t^-1 = 1 and the odd-moment paragraph; Condition 2(1) not checked against the paper.

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").
