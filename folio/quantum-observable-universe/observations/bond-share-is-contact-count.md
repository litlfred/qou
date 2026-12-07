**Conjecture (contact-dependent bond budget).** Every nuclear bond carries one share $s$, fixed by the saturated (bulk) port budget, whatever the degrees of the two nucleons it joins. A nucleon with $d$ contacts then hands out total share $d\,s$.

Under the [three-strand port cap](three-strand-port-cap.md) a nucleon of degree at least three always hands out total share three, so the pair part of the binding has no surface term. Under this conjecture a fully surrounded nucleon hands out the bulk budget and every nucleon with fewer contacts hands out strictly less; both are proved. That a surface bond keeps the bulk share is not derived. The bulk budget is three per nucleon for a strand-pair bond and six under [W6](bond-uses-one-fundamental-port.md), and which one applies is also not derived.

**Which budget the scored row uses.** In the FCC bulk a nucleon has twelve contacts. With the strand-pair budget of three, the budget that premise (P1) of the [three-strand port cap](three-strand-port-cap.md) fixes, the bulk share is $s = 1/4$. The scored rule keeps $s = 1/2$ at every contact, which is the six-port budget of [W6](bond-uses-one-fundamental-port.md). A row that uses $s = 1/2$ is therefore conditional on W6 as well, and its edges and its cells rest on different port budgets: six for the edges, three for the capped cells.

Lean: class `BondShareIsContactCount` and theorems `totalShare_bulk`, `totalShare_lt_budget`, `totalShare_strictMono` in [`ContactDependentBudgetConjecture.lean`](../lean/QOU/Nuclear/ContactDependentBudgetConjecture.lean).

Budget: `bulk_share_of_three_pairs`, `half_share_budget` in [`QuantumPortPlacement.lean`](../lean/QOU/Nuclear/QuantumPortPlacement.lean).
