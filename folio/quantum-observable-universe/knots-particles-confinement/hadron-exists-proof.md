The idea is that the crossing energy is a sum with one term per crossing, and every negative crossing contributes a negative amount. So any composite whose braid word has only negative crossings is stable, and the smallest such composite is a witness.

A witness suffices. Let $\mathfrak{H}_p$ be the composite of two unknots
$K_1 = K_2 = 0_1$ linked by the negative Hopf link, with braid word
$\beta = \sigma_1^{-2} \in B_2$; its closure is the Hopf link, whose two
components are unknots. Both crossings of $\beta$ are negative, so by
[the crossing energy](#def:crossing-energy)

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}_p) = -2\,q^{-1}.
$$

In the archimedean realisation the :refterm[aether parameter]{#aether-parameter}
is real with $q > 0$ ([aether parameter](#thm:aether-parameter-exists)),
so $-2q^{-1} < 0$ and $\mathfrak{H}_p$ satisfies the stability condition.
More generally every composite whose braid word has only negative
crossings has $\mathfrak{E}_{\mathrm{cross}} = -n_-\,q^{-1} < 0$. $\square$

In Lean, `QOU.HadronStability.crossingEnergy` is the sum over crossing signs of $q$ or $-q^{-1}$; `hopf_witness` computes $-2q^{-1}$ for $\sigma_1^{-2}$ and shows it is negative over any ordered field with $q > 0$, and `crossingEnergy_neg_of_all_negative` is the general remark.
