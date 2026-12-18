---
# qou-vtg1
$schema: bean/1.0.0
title: 'Prove conj:vertex-operator-tower-graph for general n (Bratteli star = Kron reduction for commuting new-strand pivots)'
status: completed
type: task
priority: normal
tags:
    - vertex-operator
    - tower-graph
    - kron-reduction
    - lean
created_at: 2026-12-10T16:30:00Z
updated_at: 2026-12-14T23:46:14Z
parent: b9cj
---

Opened 2026-12-10 by the vertex-operator thread (branch `claude/vertex-operator-tower-graph-2026-12-10`) from the owner's card answers *"Join A and B by a conjecture"*, *"B: Kron tower with defect"*, *"A: Bratteli path action"*.

**Statement.** `conj:vertex-operator-tower-graph` (quantum-networks-and-entanglement): for J in H_{n+1} commuting with H_n and acting by kappa_{mu lambda} on Bratteli edges, E_n(e_mu (a + bJ)^{-1}) = (sum_{lambda = mu + box} (y_lambda / y_mu) (a + b kappa_{mu lambda})^{-1}) e_mu.

**Done at n = 1.** `MathlibExt.Electrical.traced_inverse_spectral` + `QOU.QuantumObservableUniverses.VertexOperatorTowerGraph.bratteli_edge_weights`.

**Route.** E_n(e_lambda) = sum (y_lambda/y_mu) e_mu (Goodman–de la Harpe–Jones 1989; Wenzl 1988). Ring-first Lean: carry the Wedderburn split of H_n at generic q as a named hypothesis (qou-lean-rules §7c), prove the star formula over a CommRing, discharge the split over a field in a separate instantiation lemma.

**Done when.** The conjecture is promoted to a proposition with sorry-free Lean, or refuted by a computed counterexample at n = 2 or 3. Audit: `docs/audits/2026-12-10-vertex-operator-tower-graph.md`.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main @ba19585. conj:vertex-operator-tower-graph was promoted to prop:vertex-operator-tower-graph on the owner card of 2026-12-11 ("Promote, conditional on matrix units"; docs/coordination/owner-rulings.md); its status note in folio/quantum-observable-universe/quantum-networks-and-entanglement/vertex-operator-tower-graph.ts says this bean closes with that. Lean: QOU.QuantumObservableUniverses.VertexOperatorTowerStar.star_formula.
