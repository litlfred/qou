Curvature is the failure of the two covariant shifts to commute. The plain shifts of sections do commute, so when the mixed covariant shift $\tau_1\nabla_2 - \tau_2\nabla_1$ is expanded, the double shifts cancel and what is left is the connection matrices, shifted in two different orders. For the germ connection the shifts fix the increments, so the two orders differ only by the order of the factors $1 + \delta q_i$, and the first-order terms cancel to leave the commutator.

*(a) The structure equation.* Expand the left side with $\nabla_i s = \tau_i s - A_i s$ and semilinearity, $\tau_1(A_2 s) = \sigma_1(A_2)\,\tau_1 s$:
$$
  \tau_1(\nabla_2 s) - \tau_2(\nabla_1 s) = \tau_1\tau_2 s - \sigma_1(A_2)\,\tau_1 s - \tau_2\tau_1 s + \sigma_2(A_1)\,\tau_2 s = \sigma_2(A_1)\,\tau_2 s - \sigma_1(A_2)\,\tau_1 s ,
$$
because $\tau_1\tau_2 = \tau_2\tau_1$. Now write $\tau_2 s = \nabla_2 s + A_2 s$ and $\tau_1 s = \nabla_1 s + A_1 s$: the right side becomes $\sigma_2(A_1)\nabla_2 s - \sigma_1(A_2)\nabla_1 s + (\sigma_2(A_1)A_2 - \sigma_1(A_2)A_1)s$, and the last bracket is $K$. If $s$ is flat in both directions, $\nabla_1 s = \nabla_2 s = 0$, every term but $Ks$ vanishes on both sides, and $Ks = 0$.

*(b) The germ curvature.* In the [two-observer parallelogram](#rem:two-observer-parallelogram) the [probe increments](#def:probe-increment) at $p$ transport the fibre to first order by $1 + \delta q_i$, which are the connection matrices. Since the shifts are ring maps fixing $\delta q_1, \delta q_2$, $\sigma_2(1 + \delta q_1) = 1 + \delta q_1$ and $\sigma_1(1 + \delta q_2) = 1 + \delta q_2$, so
$$
  K = (1 + \delta q_1)(1 + \delta q_2) - (1 + \delta q_2)(1 + \delta q_1) = F_q .
$$
Expanding, the constant and linear terms are the same in both orders, and $F_q = \delta q_1\delta q_2 - \delta q_2\delta q_1 = [\delta q_1, \delta q_2]$. Only associativity and distributivity are used, so this holds in any ring, the Hecke algebra included.

*Consequence 1.* Since the commutator and the curvature are equal, one vanishes exactly when the other does: the observers agree if and only if the loop is flat.

*Consequence 2.* Exchanging the observers replaces $[\delta q_1, \delta q_2]$ by $[\delta q_2, \delta q_1] = -[\delta q_1, \delta q_2]$, so the curvature changes sign, as a $2$-form evaluated on a loop with reversed orientation should.

*Remark.* Over a commutative ring every commutator is zero, so the germ curvature vanishes identically: the non-commutativity of the germ algebra is what makes a nonzero $q$-curvature possible, and it promotes the parallelogram's $\delta q(p)$ to the kinematic half of how the :refterm[aether deformation parameter]{#aether-parameter} $q$ evolves locally at a point. $\square$
