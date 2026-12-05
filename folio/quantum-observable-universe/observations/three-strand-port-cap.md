**Conjecture.** In the production binding network a nucleon of degree $d$ gives each of its bonds the share $\min(1, 3/d)$ of its three quark-strand ports, and a simplex of the network carries the geometric mean of its vertices' shares.

Under the conjecture a nucleon with at most three bonds gives each bond its full weight, and no nucleon hands out more than three bonds' worth. Both are proved. The count three (one port per quark strand, rather than one per fundamental port as in $\mathrm{W6}$) is the hypothesis; the corpus does not derive it.

Lean: class `ThreeStrandPortCap` and theorems `share_eq_one_of_le_three`, `total_share_le_three` in [`ProductionBindingHypotheses.lean`](../lean/QOU/Nuclear/ProductionBindingHypotheses.lean).
