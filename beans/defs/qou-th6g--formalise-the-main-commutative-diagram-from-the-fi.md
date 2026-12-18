---
# qou-th6g
$schema: bean/1.0.0
title: 'Formalise the main commutative diagram from the field equation and the transport hypothesis (prop:main-commutative-diagram)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - apply-2026-12-11
created_at: 2026-12-11T20:23:38Z
updated_at: 2026-12-15T14:00:00Z
parent: qou-rtxm
---

prop:main-commutative-diagram (folio/quantum-observable-universe/models-of-qous). Owner card 2026-12-11 "Apply all": Lean work item, the result is not encoded. The Lean diagram_commutes chains three equalities that are fields of its input structure, one for each edge; none is derived.

## Done when
The two hypotheses of the statement (the coupling q = 1 + |<L_Theta, F_A^+>| for the Levi form solving Ric = T^(q); the transport property of the Schrödinger equation from the jet coaction) appear as hypotheses, and the commutativity in the stated sense (both paths select the same q and the transported section lies in the selected solution space) is derived in Lean.

## Drain note 2026-12-15

Grouped on theme card B (Lean de-vacuification and gaps) for the owner. (thread "Draw the nine paper figures".)

## Summary of Changes

Done: main_commutative_diagram_square takes both hypotheses as hypotheses and derives the agreement (owner card 2026-12-11, lean.ref retargeted). Re-check: /mnt/project-files/milestone-drain-2026-12-15/batch-figures-followup/lean-gaps-handoff.md.
