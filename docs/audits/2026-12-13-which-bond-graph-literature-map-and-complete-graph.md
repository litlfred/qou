# Which bond graph does a nucleus have? Literature map and a complete-graph test (EXPLORATION, 2026-12-13)

Scope (a). Exploration; nothing wired; raw stays default. Preregistration: `computations/probes/framed_trace_low_nuclides/PREREGISTRATION_complete.md`. Probe: `framed_complete_graph.py`.

## Literature first (corpus; library/ not searched)
* `2026-07-11-mnk-coordination-graph-body-order-tower.md`: the single-graph max-binding selection rule is refuted; coordination is a body-order tower. qou-v0yw open.
* qou-556v (completed) and `QOU.Mass.CoordinationSaturation`: the complete graph K_A gives unbounded B/A = eps(A-1)/2, excluded structurally; bounded degree is needed (and no bounded-degree graph carries Coulomb).
* `ChainBondOrderDependence`: chain sum is arrangement-invariant iff L_pp = L_pn = L_nn. qou-48is (todo): the ordering p..pn..n is unlicensed; tr_M depends on it at O(10 %) for A >= 3.
So no derived rule exists in the corpus; the question was reframed, not closed.

## Candidate rule (symmetry, not fit)
The only graph on A labelled nucleons invariant under every relabelling is K_A. For A <= 3 it has degree <= 2 and is compatible with saturation; for A >= 4 saturation excludes it at large A.

## Result
A = 3 (K_3 = the triangle of PR 13972): 3H framed 8.364 MeV (-1.39 % vs AME 8.482), 3He framed 8.153 (+5.63 % vs 7.718); control 0.0.
A = 4 (K_4, 6 bonds): NOT obtained. The run was killed for lack of memory twice (about 9 GB and rising before the kill; the framed trace route uses the non-fast character path on 12 strands). Preregistered prediction 2 and 3 are therefore unmet, not refuted.

## Reading
The symmetry argument selects K_A and, together with saturation, gives a clean statement: a label-independent bond graph is derivable only up to A = 3; beyond that the rule and the structural saturation bound conflict, which is consistent with qou-v0yw being a tower problem. The A = 3 agreement is confounded with bond count (see `2026-12-13-framed-trace-cyclic-triangle-word.md`) and is not a prediction.
Next honest step: run K_4 with the fast transfer path (`fast=True` after checking it handles letters outside the template set) or on a larger machine.
