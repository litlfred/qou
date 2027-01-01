*Write the Markov trace ([Jones--Markov trace](#thm:markov-trace-ring-level)) on $H_n(R, q)$ in Wedderburn form, $\mathrm{tr}_M = \sum_{\lambda \vdash n} y_\lambda \chi^\lambda$, over a commutative coefficient ring $R$, and let $\mathrm{lev}(\lambda)$ be the level (energy index) of the block $\lambda$. For $\ell \ge 0$ define the **graded Markov trace** at index $\ell$ as the part of the trace carried by the blocks of index $\ell$,*

$$
  \mathrm{tr}_{M, \ell}(x) \;:=\; \sum_{\mathrm{lev}(\lambda) = \ell} y_\lambda\, \chi^\lambda(x), \qquad x \in H_n(R, q).
$$

*Then for every closed braid $K$ with normal form $T_w$ and support level $\ell(K, q)$ (the maximum block index $\mathrm{lev}(\lambda)$ at which $y_\lambda \chi^\lambda(T_w) \neq 0$ in $R$):*

1. *$\mathrm{tr}_{M, \ell}(T_w) = 0$ for every $\ell > \ell(K, q)$;*
2. *$\mathrm{tr}_M(T_w) = \sum_{\ell = 0}^{N} \mathrm{tr}_{M, \ell}(T_w)$ for every $N \ge \ell(K, q)$.*

**Scope.** The graded trace is the trace of the component of $x$ in the blocks of index $\ell$: when the central idempotents $e_\lambda$ exist, $\mathrm{tr}_{M, \ell}(x) = \mathrm{tr}_M(e_{(\ell)}\, x)$ with $e_{(\ell)} = \sum_{\mathrm{lev}(\lambda) = \ell} e_\lambda$. It is defined at every index over any commutative ring $R$, so no condition on the trace form is needed. Descent of the trace along a descending filtration is a separate construction that exists only at the levels where the trace vanishes on the next level.
