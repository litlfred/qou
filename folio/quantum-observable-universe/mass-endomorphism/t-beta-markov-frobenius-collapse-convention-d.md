The two hypotheses of [the minimum-norm collapse](#prop:t-beta-markov-frobenius-collapse) hold for the Markov trace at convention D, for every number of strands, and its null cone is exactly the part of the algebra that the trace does not see. So the collapse holds there with no further assumption, and the minimiser $S \cdot 1$ is unique exactly up to elements that only the blocks with three or more rows see.

## Statement

*Let $K$ be an ordered field, $q \in K$ with $q > 1$, and let $\mathrm{tr}_M$ be the Markov trace on $H_n(K, q)$ at $z = q^3/(q^2+1)$, written as $\mathrm{tr}_M = \sum_{\lambda \vdash n} y_\lambda\, \mathrm{tr}\,\rho_\lambda$ with $\rho_\lambda$ the seminormal representations and $y_\lambda$ the Ocneanu weights. Let $X \mapsto X^\dagger$ be the $K$-linear anti-involution of $H_n(K, q)$ fixing each $\sigma_i$. Then*

1. *(I) $\mathrm{tr}_M(X^\dagger) = \mathrm{tr}_M(X)$ for every $X$;*
2. *(P) $\mathrm{tr}_M(Y Y^\dagger) \ge 0$ for every $Y$;*
3. *$\mathrm{tr}_M(Y Y^\dagger) = 0$ if and only if $\rho_\lambda(Y) = 0$ for every shape $\lambda \vdash n$ with at most two rows.*

*So the collapse holds unconditionally at this $z$: if $\mathrm{tr}_M(X) = S$ then $S^2 \le \mathrm{tr}_M(X X^\dagger)$, with equality exactly when $X - S\cdot 1$ acts by zero on every block of at most two rows.*
