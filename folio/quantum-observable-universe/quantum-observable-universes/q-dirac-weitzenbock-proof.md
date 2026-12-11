**Proof.** Expanding the square in the ring of endomorphisms, keeping the order of the factors, gives $(d_q + \delta)(d_q + \delta) = d_q \circ d_q + (d_q \circ \delta + \delta \circ d_q) + \delta \circ \delta$. The last term is zero by hypothesis, the middle term is $\Delta^q$, and the first is $F^q$, which [the square of $d_q$](#prop:dq-square-varying-parameter) writes out. That is item 1.

For item 2, anticommutation is additive: $\gamma \circ (d_q + \delta) = -d_q \circ \gamma - \delta \circ \gamma = -(d_q + \delta) \circ \gamma$. For the curvature, moving $\gamma$ through the two factors of $d_q \circ d_q$ changes the sign twice: $\gamma \circ d_q \circ d_q = -d_q \circ \gamma \circ d_q = d_q \circ d_q \circ \gamma$.

For item 3, a constant parameter has $\ell = 0$, and the remaining term of $F^q$ is $T_q$ applied to $(1 - q^{-1})\, d \circ \pi_V \circ d$. At $q = 1$ the twist $T_q$ is the identity, $d_q = d$, and $d \circ d = 0$. $\square$
