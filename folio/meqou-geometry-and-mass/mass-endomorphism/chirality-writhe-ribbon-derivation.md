*Let $\beta \in H_n(q)$ be a braid with integer writhe $w(\beta)$, let $\mathrm{tr}_M = \sum_{\lambda \vdash n} y_\lambda \chi^\lambda$ be the Markov trace in Wedderburn form, and let $\Delta_n^2$ be the full twist. Suppose each $y_\lambda$ and each $\chi^\lambda(\beta)$ is a rational function of $q$ regular at $q = 1$, and $\mathrm{tr}_M(\beta)$ does not vanish at $q = 1$. Then the ribbon-framed chirality factor*

$$
  a^{\mathrm{fr}}_K(\beta)
  \;=\;
  \frac{\mathrm{tr}_M\bigl(\beta\,\Delta_n^{2w(\beta)}\bigr)}{\mathrm{tr}_M(\beta)}
$$

*satisfies, as $q \to 1$,*

$$
  a^{\mathrm{fr}}_K(\beta)
  \;=\;
  1 \;+\; w(\beta)\,\langle c\rangle_\beta\, h \;+\; O(h^2),
  \qquad
  \langle c\rangle_\beta = \frac{\sum_\lambda y_\lambda\,\chi^\lambda(\beta)\,\kappa_\lambda}{\sum_\lambda y_\lambda\,\chi^\lambda(\beta)},
$$

*where $h = q - q^{-1}$ and $\kappa_\lambda = \sum_{x \in \lambda} c(x)$ is the total content of $\lambda$. In particular $a^{\mathrm{fr}}_K(\beta) = 1 + w(\beta)\,h + O(h^2)$ whenever $\langle c\rangle_\beta = 1$.*

The expansion comes from an identity that holds at every $q$ where $\mathrm{tr}_M(\beta) \neq 0$,

$$
  a^{\mathrm{fr}}_K(\beta) - 1
  \;=\;
  h\,\frac{\sum_\lambda y_\lambda\,\chi^\lambda(\beta)\;q^{w\kappa_\lambda}[w\kappa_\lambda]_q}{\sum_\lambda y_\lambda\,\chi^\lambda(\beta)},
  \qquad w = w(\beta),
$$

with $[m]_q = (q^m - q^{-m})/(q - q^{-1})$: the deviation from $1$ is $h$ times the average of $q^{w\kappa}[w\kappa]_q$, which becomes $w\,\kappa$ at $q = 1$.

The first-order Hecke deformation factor is therefore fixed by the topological writhe, weighted by the average content. The ribbon-framed factor $a^{\mathrm{fr}}_K$ is the :refterm[chirality factor]{#frobenius-self-pairing-chirality} $a_K$, taken in the Kauffman (blackboard) framing of the closure. The normalised Frobenius self-pairing $\tau(\beta\beta^*)/\tau(1)$ is a different quantity: with the antipode it is $1$ for every braid ([the antipode self-pairing](#rem:antipode-self-pairing-is-one)), and its [values](#prop:chirality-self-pairing-values) on the trefoil have first-order term $0$ or $3zh$ under the mirror and reversal readings of $\beta^*$.
