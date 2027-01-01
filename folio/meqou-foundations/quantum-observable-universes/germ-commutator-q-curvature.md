*Let $S$ be a ring, possibly non-commutative, such as a ring of endomorphism-valued functions or the Hecke algebra $H_n(R[[h]], q)$, and let $M$ be an $S$-module of sections. Two observation directions carry [$q$-flat connections](#speculative-open-problems:def:q-flat-connection) $\nabla_i = \tau_i - A_i$ ($i = 1, 2$): $\tau_i \colon M \to M$ is an additive shift, semilinear over a ring endomorphism $\sigma_i$ of $S$ ($\tau_i(a s) = \sigma_i(a)\,\tau_i(s)$), the two shifts commute, and $A_i \in S$ acts by left multiplication. Their curvature is*

$$
  K = \sigma_2(A_1)\,A_2 - \sigma_1(A_2)\,A_1 \in S .
$$

*(a) Structure equation. For every section $s$,*

$$
  \tau_1(\nabla_2 s) - \tau_2(\nabla_1 s) \;=\; \sigma_2(A_1)\,\nabla_2 s - \sigma_1(A_2)\,\nabla_1 s + K s ,
$$

*so $K$ annihilates every section flat in both directions.*

*(b) Germ commutator. At a point $p$, let two independent [observations](#def:observation) have probe increments $\delta q_1, \delta q_2 \in S$ fixed by both coefficient shifts, and take the germ connection $A_i = 1 + \delta q_i$. Then its curvature is the commutator of the observations, which is also the transport defect around the parallelogram they span:*

$$
  K \;=\; [\delta q_1,\, \delta q_2] \;=\; F_q, \qquad F_q = (1 + \delta q_1)(1 + \delta q_2) - (1 + \delta q_2)(1 + \delta q_1).
$$

This is the formal core of the two-observer parallelogram
([two-observer parallelogram](#rem:two-observer-parallelogram)): the
local disagreement between two observers *is* the curvature of the
$q$-flat connection on the infinitesimal loop they trace. Two structural
consequences follow.

1. **Agreement $\iff$ flatness.** The observers agree
   ($[\delta q_1, \delta q_2] = 0$) iff the curvature vanishes,
   $K = F_q = 0$, the boson / $q$-flat case.
2. **Antisymmetry.** Swapping the two observers negates the curvature,
   $F_q \mapsto -F_q$: the curvature is a genuine $2$-form on the loop.

For probes that are combinations of two neighbouring crossings, [a determinant decides](#prop:germ-commutator-determinant) whether $F_q \neq 0$. In some larger probe spaces independence of the two directions is not enough. In the probe space $W_1$ of [electromagnetic observation](#rem:observation-photon-probe) it is: there, independent directions never commute.
