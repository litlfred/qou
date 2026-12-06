**Conjecture.** In the production complex with $n_e$ edges and $n_t$ triangles, every bond carries the share
$$s \;=\; z_D^{\,n_t/n_e},\qquad z_D = \frac{q^3}{q^2+1},$$
of its pair weight: the Markov weight raised to the number of completed cells per edge, with no cap. The capped form $z_D^{\min(1,\,n_t/n_e)}$ is the sibling hypothesis; it equals this one whenever $n_t \le n_e$.

The exponent is a count, not a derived value (the Markov step per cell reduces to a cell count but does not fix it), and the rule was motivated by a trend in the best uniform share seen before the rule was written. On the 2542-nuclide AME2020 table with the corpus Coulomb column the uncapped rule lowers the mean error of the production binding from $6.11\%$ to $3.92\%$; the capped rule raises it to $7.89\%$.

Lean: class `EdgeShareIsMarkovPowerOfCellsUncapped` and theorem `uncapped_eq_capped_of_le` in [`EdgeShareUncappedCapped.lean`](../lean/QOU/Core/EdgeShareUncappedCapped.lean) (the class itself is in [`EdgeShareIsMarkovPowerOfCellsUncapped.lean`](../lean/QOU/Transcendental/Nuclear/EdgeShareIsMarkovPowerOfCellsUncapped.lean)).
