*Let $K$ be a commutative ring, $q \in K$ a unit, $Q = q^2$, and suppose $[3]_Q = 1 + Q + Q^2$ is a unit in $K$. Define the level-three Markov parameter*

$$
  z_3 \;=\; \frac{q^5}{1 + q^2 + q^4},
$$

*and for any Young diagram $\mu$ let $w_\mu(q, z)$ be the Ocneanu weight*

$$
  w_\mu(q, z) \;=\; \prod_{(i, j) \in \mu} \frac{q^{2i}(q^2 - 1 - q z) + q^{2j + 1} z}{q^{2 h(i, j)} - 1},
$$

*with $0$-indexed cells $(i, j)$, hook length $h(i, j)$, and division interpreted via multiplication by the ring inverse when the denominator is a unit and $0$ otherwise. Then:*

1. *Every Young diagram $\mu$ with four or more rows ($\mu_3 > 0$, so $(3, 0) \in \mu$) satisfies $w_\mu(q, z_3) = 0$.*
2. *If moreover $q^2 - 1$, $q^4 - 1$, and $q^6 - 1$ are units in $K$, the three-row column singlet $\mu = (1, 1, 1)$ has $w_{(1, 1, 1)}(q, z_3)$ a unit in $K$ (and hence nonzero whenever $K \neq 0$).*

The parameter $z_3$ is the $N = 3$ member of the level-$N$ Wenzl--Ocneanu family $z_N = q^{2N - 1} / [N]_Q$ (HOMFLY-PT specialisation $a = q^N$), where for invertible $q$ and $[N]_Q$ the Ocneanu weight coincides with Wenzl's hook-content formula $Q^{n(\mu)} [N]_Q^{-|\mu|} \prod_x (1 - Q^{N + c(x)})/(1 - Q^{h(x)})$ ($c(i, j) = j - i$, $n(\mu) = \sum i$) \cite{wenzl1988, orellana1998}, sitting one rank above the two-row parameter $z_2 = q^3 / (1 + q^2)$. For any commutative ring $K$ in which $q$ and $[N]_Q$ are units, the normalised $q^{2b}$-weighted trace ($b = 0, \dots, N - 1$) of the Jimbo action of $H_n(q)$ on $(K^N)^{\otimes n}$ satisfies the Markov closure rules with parameter $z_N$; by inductive uniqueness on strand count, every Markov trace at parameter $z_N$ coincides with that representation trace, so every element acting as zero on $(K^N)^{\otimes n}$ lies in the radical of the trace.

> **Scope.** Items 1 and 2 and the level-$N$ trace factorisation hold over any commutative ring satisfying the stated unit hypotheses. Over a field with $q \neq 0$ and $q^2$ not a root of unity, the principal Schur specialisation gives the exact converse row cap at every level $N \ge 1$ ($w_\mu(q, z_N) = 0 \iff \ell(\mu) > N$), and [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality) \cite{crampe-poulain-dandecy2020} together with [the three-strand rank-three commutant](#prop:three-strand-sl3-schur-weyl-commutant) retains $(3)$, $(2, 1)$, and $(1, 1, 1)$ at $N = 3$ while killing $(1, 1, 1)$ at $N = 2$.
