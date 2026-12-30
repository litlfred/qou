*Let $R$ be a commutative ring with a unit $q$ and an inverse of $1 + q^{2}$, and let $\mathrm{ev} \colon R \to K$ be a ring homomorphism with $\mathrm{ev}(q) = 1$. Let $L$ be a commutative ring that contains $R$ and in which $\hbar_q = 1 - q^{-1}$ is a unit. Let $\tau \colon H_n(R, q) \to R$ be a linear form, such as the Markov trace, let $\mathfrak{m} \in R$ be the [mass](#meqou-geometry-and-mass:def:mass-identity) of a braid class, and let $\varepsilon = \pm 1$.*

1. *If $v \in R$ has $\mathrm{ev}(v) \neq 0$, then no element $\Phi$ of $H_n(R, q)$ satisfies $\varepsilon\,\mathfrak{m} + \tau(\Phi) = v/\hbar_q^{2}$ in $L$.*
2. *If $\varepsilon\,\mathfrak{m} + \tau(\Phi) = 0$, then $\tau(\Phi) = -\varepsilon\,\mathfrak{m}$. This is not $0$ when $R$ has a homomorphism to a nonzero ring in which $q^{2} - q + 1 = 0$.*

Take $R = \mathbb{R}[q^{\pm 1}, (1+q^{2})^{-1}]$, $L = \mathbb{R}(q)$ and $v = \mathrm{Vol}(K)$. Part 1 says that if $\mathrm{Vol}(K)$ is not $0$, no element of the Hecke algebra has a trace that completes the mass to the [vacuum volume scale](#def:vacuum-volume-scale) $\mathrm{Vol}(K)/\hbar_q^{2}$. Part 2 is the case $\mathrm{Vol}(K) = 0$, for example a torus knot: such a trace is minus the mass, and it is not $0$. The sign $\varepsilon$ covers the absolute value of the mass on every interval of $q$ where the mass keeps its sign.

In particular the transient part of the [Hecke mass element](#def:hecke-mass-element) does not supply the difference between the mass and the volume scale.

The coefficients of $\Phi$ must have a value at $q = 1$. The proposition therefore does not cover infinite products such as the quantum dilogarithm, which have none. It is a statement about functions of $q$, and does not exclude an equality at one number $q$.
