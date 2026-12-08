The curvature of a connection on an infinitesimal loop is the failure of transport around the loop to return to the identity, and to first order transport along a direction $\delta q$ is $1 + \delta q$. So the identity is a short computation in a non-commutative ring: going around the parallelogram one way and then the other way, the first-order terms cancel and only the ordering of the two increments remains.

*The identity.* In the [two-observer parallelogram](#rem:two-observer-parallelogram) the two [observations](#def:observation) at $p$ transport the fibre by $T_1 = 1 + \delta q_1$ and $T_2 = 1 + \delta q_2$, and $F_q = T_1T_2 - T_2T_1$ is the difference between the two orders of traversal. Expanding,
$$
  T_1T_2 - T_2T_1 = (1 + \delta q_1 + \delta q_2 + \delta q_1\delta q_2) - (1 + \delta q_2 + \delta q_1 + \delta q_2\delta q_1) = \delta q_1\delta q_2 - \delta q_2\delta q_1 ,
$$
because the constant and linear terms are the same in both orders. The right side is $[\delta q_1, \delta q_2]$. No relation in $R$ is used beyond associativity and distributivity, so the identity holds in any ring, the Hecke algebra $H_n(R[[h]], q)$ included.

*Consequence 1.* Since the commutator and $F_q$ are equal, one vanishes exactly when the other does: the observers agree if and only if the loop is flat.

*Consequence 2.* Exchanging the observers replaces $[\delta q_1, \delta q_2]$ by $[\delta q_2, \delta q_1] = -[\delta q_1, \delta q_2]$, so $F_q$ changes sign, as a $2$-form evaluated on a loop with reversed orientation should.

The formal check is `commutator_eq_curvature` for the identity, `agree_iff_flat` for consequence 1 and `curvature_antisymm` for consequence 2.

*Remark.* Over a commutative ring every commutator is zero, so by the identity $F_q = 0$ identically: the non-commutativity of the germ algebra is what makes the $q$-curvature possible. Here $F_q$ is the transport defect by definition; reading it as the intrinsic curvature of the $q$-flat connection is an interpretation of that definition, and it promotes the parallelogram's $\delta q(p)$ to the kinematic half of how the :refterm[aether parameter]{#aether-parameter} $q$ evolves locally at a point. $\square$
