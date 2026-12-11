---
# qou-si8d
$schema: bean/1.0.0
title: 'Prove or refute conj:b1-torus-knot-rows-theorem (torus-knot rows of the depth correspondence)'
status: todo
type: task
tags:
    - result-completeness
    - conjecture-tracking
created_at: 2026-12-08T00:45:00Z
updated_at: 2026-12-08T00:45:00Z
parent: qou-vwtg
---

folio/quantum-observable-universe/appendix-surreals/b1-torus-knot-rows-theorem.ts was demoted from prop: to conj: on 2026-12-08 (owner card 2026-12-08). Its Lean (QOU.AppendixSurreals.B1TorusKnotRowsTheorem.b1_torus_knot_rows) applies an implication field of an uninstantiated context class whose propositions are opaque.

External inputs: torus-knot complements are Seifert-fibred, so Vol = 0 (thurston1978); the Chern--Simons values are rational multiples of pi^2 (Kirk--Klassen 1990; Freed--Gompf 1991); the volume conjecture for torus knots (kashaev-tirkkonen2014, main theorem). The paper's own step is the placement of these values in the period filtration P_n of the depth correspondence (Vol = 0 in P_2/P_1; pi^2 Q in P_2), which needs a formal model of the filtration.

## Done when
A Lean model of the depth filtration in which pi^2 lies in P_2 and 0 lies in every step proves the torus-knot row statement, with the three external results as cited class hypotheses, after which the block is restored to prop: with an agreement review; or the row statement is shown to need more than these inputs.
