**Conjecture (C3).** The nucleon mass split $m_n - m_p$ is the absolute value of the decay functional times one positive energy scale $\Lambda$.

With the decay functional of N33 (the per-state [sector mass](#def:sector-labelled-mass) difference, for which C1 is a theorem), the functional is a difference of masses, so it measures $m_n - m_p$ (reading R2, owner 2026-12-07). The β-decay $Q$-value then follows from the masses alone: $Q_\beta = (m_n - m_p) - m_e = |\varepsilon|\,\Lambda - m_e$ (`qbeta_eq_of_split`). The scale is posited, not derived: that it is the U-1 class unit $m_e/f$ with the tower factor, and that the functional is scaled by it and by no other factor, is the hypothesis. A weak-vertex amplitude does not enter $Q_\beta$; it governs the decay rate.

The earlier reading R1, $Q_\beta = |\varepsilon|\,E_0$ (class `DecayEnergyScale` in [`DecayConjectures.lean`](../lean/QOU/Nuclear/DecayConjectures.lean)), is kept as a labelled backup. The two readings cannot both hold with one scale: together they force $m_e = 0$ (`r1_r2_conflict`).

Lean: class `NucleonSplitScale` in [`NucleonSplitScale.lean`](../lean/QOU/Nuclear/NucleonSplitScale.lean).
