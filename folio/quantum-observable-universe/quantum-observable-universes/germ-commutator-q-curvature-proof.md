The curvature of a connection on an infinitesimal loop is the failure of transport around the loop to return to the identity, and to first order transport along a direction $\delta q$ is $1 + \delta q$. So the identity is a short computation in a non-commutative ring: going around the parallelogram one way and then the other way, the first-order terms cancel and only the ordering of the two increments remains.

*The identity.* In the [two-observer parallelogram](#rem:two-observer-parallelogram) the two [observations](#def:observation) at $p$ transport the fibre by $T_1 = 1 + \delta q_1$ and $T_2 = 1 + \delta q_2$. The $q$-curvature on the loop they span is the transport defect $F_q = T_1T_2 - T_2T_1$, the difference between the two orders of traversal. Expanding,
$$
  T_1T_2 - T_2T_1 = (1 + \delta q_1 + \delta q_2 + \delta q_1\delta q_2) - (1 + \delta q_2 + \delta q_1 + \delta q_2\delta q_1) = \delta q_1\delta q_2 - \delta q_2\delta q_1 ,
$$
because the constant and linear terms are the same in both orders. The right side is $[\delta q_1, \delta q_2]$. No relation in the Hecke algebra $H_n(R[[h]], q)$ is used beyond associativity and distributivity, so the identity holds in any ring.

*Consequence 1.* Since the commutator and $F_q$ are equal, one vanishes exactly when the other does: the observers agree if and only if the loop is flat. Over a commutative ring every commutator is zero, so $F_q = 0$ identically, which is the remark that non-commutativity of the germ algebra is what makes $F_q$ possible.

*Consequence 2.* Exchanging the observers replaces $[\delta q_1, \delta q_2]$ by $[\delta q_2, \delta q_1] = -[\delta q_1, \delta q_2]$, so $F_q$ changes sign, as a $2$-form evaluated on a loop with reversed orientation should.

Two parts of the statement are readings rather than consequences of this computation. The claim that non-cocommutativity of the Hopf structure generically forces $F_q \neq 0$ for fermionic observations is not derived here; the computation shows only that $F_q$ is the commutator, which is nonzero exactly when the two increments fail to commute. The identification of this $F_q$ with the intrinsic curvature of the $q$-flat connection is likewise a reading of the definition of $F_q$ as a transport defect. The Lean declarations `QOU.LocalQ.ObservationParallelogram.commutator_eq_curvature`, `agree_iff_flat` and `curvature_antisymm` prove the identity and both consequences over an arbitrary ring, with $F_q$ defined as the transport defect. $\square$
