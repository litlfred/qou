**Conjecture (C3).** The β-decay $Q$-value is the absolute value of the decay functional times one positive energy scale.

Under C2 and C3, with the decay functional of N33 (the [sector mass](#def:sector-labelled-mass) difference, for which C1 is a theorem), $Q_\beta = |f(q)|$ times the scale (`qbeta_eq_of_conjectures`, `sectorDecay_isWeightTrace`). The scale is posited, not derived: whether it is $E_0$ or the unit U-1 that the owner adopted on 2026-12-04, and that the decay functional is scaled by it and by no other factor, is the hypothesis.

**A factor the scale must carry.** Moving the pivot $K$ past the lowering operator gives $KFK^{-1} = q^{-2}F$, and the quantum trace of $K^{\otimes 3}$ on $V^{\otimes 3}$ is $[2]^3$, not $2^3$. A decay functional evaluated with the pivotal trace and normalised classically therefore carries the factor $q^{-2}([2]/2)^3$, so "scaled by $E_0$ and by no other factor" holds only once that factor is either inside the decay functional or named in the scale.

Lean: class `DecayEnergyScale` in [`DecayConjectures.lean`](../lean/QOU/Nuclear/DecayConjectures.lean).

Pivot: `pivot_conj_lower`, `pivot_trace_three`, `identity_trace_three` in [`PivotVertexCommutation.lean`](../lean/QOU/Nuclear/PivotVertexCommutation.lean).
