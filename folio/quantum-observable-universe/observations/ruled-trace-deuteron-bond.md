**Conjecture.** The γγ bond between two nucleons is the braid word $V(2)^3 = (\sigma_2\sigma_3^{-1})^3$, and the binding of the bonded pair is its convention-D Markov trace times the tower energy factor.

The word was picked by the cheapest-passing rule and the tower factor was ruled; neither is derived. The $p = n$ cell does not resolve flavour.

Lean: class `RuledTraceBond` and theorem `binding_eq_ruled` in [`ConditionalRowConjectures.lean`](../lean/QOU/Observations/ConditionalRowConjectures.lean).
**Conjecture.** The deuteron binding is $B_2 = U \cdot \log\bigl(|\mathrm{tr}\,M_{\mathrm{free}}|/|\mathrm{tr}\,M_{\mathrm{atom}}|\bigr)$ on the canonical lossless trace, with the γγ bond $V(2)^{\otimes 3}$ and the ruled tower unit $U = E_0 = m_e/\bigl(q(q-1)\bigr)/(1-\hbar_q^2)$.

Two choices are hypotheses: the bond $V(2)^{\otimes3}$ was picked as the cheapest that passes, not by the binding, and the tower unit $E_0$ is ruled, not derived. Since 2026-12-04 the adopted energy unit is $m_e/f$ with $f = q^2(q^2-1)/(q^4+1)$ (U-1), with $E_0$ kept as a backup. The two units differ by the proved factor $q(q+1)/(q^4+1)$, so this row is stated here on its original unit and is stale until it is re-run on U-1. In this cell $p = n$, so flavour is not resolved.

Lean: class `RuledTraceDeuteronBond` and theorem `tower_unit_over_U1` in [`NuclearBindingConjectures.lean`](../lean/QOU/Nuclear/NuclearBindingConjectures.lean).

A second Lean form of this conjecture (`QOU.Observations.ConditionalRowConjectures`) was moved to the Recycle Bin by the owner's card tap of 2026-12-04 ("Keep tapped forms, bin the others").
