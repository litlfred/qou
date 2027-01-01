Let $R$ be any commutative ring, let $\mathrm{tr}_M(x) = \sum_{\lambda \vdash n} y_\lambda \chi^\lambda(x)$ be the [Jones--Markov trace](#thm:markov-trace-ring-level) in Wedderburn form on $H_n(R, q)$, and let $\mathrm{lev}(\lambda) \in \mathbb{N}$ assign a non-negative integer level to each block $\lambda$. Define the **graded Markov trace** at level $\ell \ge 0$ by

$$
  \mathrm{tr}_{M, \ell}(x) \;:=\; \sum_{\mathrm{lev}(\lambda) = \ell} y_\lambda\, \chi^\lambda(x).
$$

If $x \in H_n(R, q)$ has support level at most $L$ (meaning $y_\lambda \chi^\lambda(x) = 0$ for every $\lambda$ with $\mathrm{lev}(\lambda) > L$), then:

1. $\mathrm{tr}_{M, \ell}(x) = 0$ for every $\ell > L$;
2. $\mathrm{tr}_M(x) = \sum_{\ell = 0}^{N} \mathrm{tr}_{M, \ell}(x)$ for every $N \ge L$.
