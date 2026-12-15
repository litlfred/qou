**Proposition (existence of the graded Markov trace).**
*Let $R$ be a commutative ring and let $H_n(R, q)$ carry a Markov trace $\mathrm{tr}_M$ ([Jones–Markov trace](#thm:markov-trace-ring-level)), so that $\mathrm{tr}_M(xy) = \mathrm{tr}_M(yx)$. Let $\varepsilon_0, \varepsilon_1, \ldots$ be orthogonal central idempotents of $H_n(R, q)$, where $\varepsilon_\ell$ is the sum of the Wedderburn block idempotents at the $\ell$-th energy level. Write $P_\ell = \varepsilon_0 + \cdots + \varepsilon_\ell$ and let the confinement filtration be the ascending chain*

$$
  J_\ell \;=\; \{\, x \in H_n(R, q) \;:\; x P_\ell = x \,\}, \qquad J_0 \subseteq J_1 \subseteq \cdots .
$$

1. *The graded piece is a block: $x \mapsto x\varepsilon_\ell$ maps $J_\ell$ onto $H_n(R, q)\,\varepsilon_\ell$ with kernel $J_{\ell-1}$, so $J_\ell / J_{\ell-1} \cong H_n(R, q)\,\varepsilon_\ell$.*
2. *At every level the functional*

$$
  \mathrm{tr}_{M, \ell}(x) \;=\; \mathrm{tr}_M(x\,\varepsilon_\ell)
$$

   *vanishes on $J_{\ell-1}$, so it is defined on $J_\ell / J_{\ell-1}$ with no further condition, and it is a trace: $\mathrm{tr}_{M,\ell}(xy) = \mathrm{tr}_{M,\ell}(yx)$.*
3. *For $w \in S_n$, the value $\mathrm{tr}_{M, \ell}(T_w)$ depends only on $w$: the product of the generators along any reduced word for $w$ is $T_w$, so any two reduced words give the same value.*

The trace $\mathrm{tr}_{M,\ell}$ is the restriction of $\mathrm{tr}_M$ to the block sum at level $\ell$. It is not, in general, a descent of $\mathrm{tr}_M$ along $J_\ell \to J_\ell / J_{\ell-1}$: that would need $\mathrm{tr}_M(J_{\ell-1}) = 0$, which fails whenever a lower block carries a non-zero trace weight. Multiplying by the central idempotent $\varepsilon_\ell$ is what makes the graded trace exist at every level.

**Empirical witness.** The formal derivation emits exact algebraic values for the :refterm[proton]{#categorical-proton}, :refterm[neutron]{#categorical-neutron}, and deuteron atoms. These agree with the Habiro-side values to a relative tolerance of $10^{-9}$.
