*Let $J^\bullet$ be the Gröbner–Shirshov filtration of $H_n(q)$ by two-sided ideals, and let $\ell \in \mathbb{N}$. There is a $\mathbb{Q}(q)$-linear trace*

$$
  \mathrm{tr}_{M, \ell}
  \;:\;
  J^\ell / J^{\ell+1}
  \;\longrightarrow\;
  \mathbb{Q}(q)
$$

*whose composite with the projection $J^\ell \twoheadrightarrow J^\ell/J^{\ell+1}$ is the restriction of $\mathrm{tr}_M$ to $J^\ell$ if and only if $\mathrm{tr}_M$ vanishes on $J^{\ell+1}$, and it is then unique. When the trace form $(x, y) \mapsto \mathrm{tr}_M(xy)$ is non-degenerate, this condition holds if and only if $J^{\ell+1} = 0$.*

The trace form is not always non-degenerate. At the Markov parameter $z = q^3/(q^2+1)$ the trace vanishes on every block with three or more rows, so for $n \ge 3$ its radical $\operatorname{rad}\mathrm{tr}_M = \{x : \mathrm{tr}_M(xy) = 0 \text{ for all } y\}$ is non-zero. Since $J^{\ell+1}$ is a two-sided ideal, $\mathrm{tr}_M$ vanishes on it exactly when $J^{\ell+1} \subseteq \operatorname{rad}\mathrm{tr}_M$, and that is the descent condition there. For a non-degenerate trace form the Markov trace descends only at the top non-zero level of the filtration; on lower levels a graded functional $J^\ell/J^{\ell+1} \to \mathbb{Q}(q)$ requires a choice of complement or a degenerate trace.
