> *General Volume 0 foundation:* The block-level graded Markov trace decomposition over any commutative ring is proved in Volume 0 ([graded Markov trace decomposition](#meqou-foundations:prop:block-energy-graded-markov-trace)); this Volume 2 entry specialises it to the confinement-level grading.

*Write the Markov trace ([Jones–Markov trace](#meqou-foundations:thm:markov-trace-ring-level)) on $H_n(R, q)$ in Wedderburn form, $\mathrm{tr}_M = \sum_{\lambda \vdash n} y_\lambda \chi^\lambda$, over a commutative coefficient ring $R$, and let $\mathrm{lev}(\lambda)$ be the energy index of the block $\lambda$. For $\ell \ge 0$ define the **graded Markov trace** at index $\ell$ as the part of the trace carried by the blocks of index $\ell$,*

$$
  \mathrm{tr}_{M, \ell}(x) \;:=\; \sum_{\mathrm{lev}(\lambda) = \ell} y_\lambda\, \chi^\lambda(x), \qquad x \in H_n(R, q).
$$

*Then for every closed braid $K$ with normal form $T_w$ and :refterm[confinement level]{#confinement-level} $\ell(K, q)$:*

1. *$\mathrm{tr}_{M, \ell}(T_w) = 0$ for every $\ell > \ell(K, q)$;*
2. *$\mathrm{tr}_M(T_w) = \sum_{\ell = 0}^{N} \mathrm{tr}_{M, \ell}(T_w)$ for every $N \ge \ell(K, q)$.*

The graded trace is the trace of the component of $x$ in the blocks of index $\ell$: when the central idempotents $e_\lambda$ exist, $\mathrm{tr}_{M, \ell}(x) = \mathrm{tr}_M(e_{(\ell)}\, x)$ with $e_{(\ell)} = \sum_{\mathrm{lev}(\lambda) = \ell} e_\lambda$. It is defined at every index, so no condition on the trace form is needed. The [descent of the trace along a descending filtration](#prop:graded-markov-trace-from-gs-filtration) is a different construction, which exists only at the levels where the trace vanishes on the next level.
