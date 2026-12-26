*Let $R$ be a commutative ring and $q \in R$. On $V^{\otimes 3}$, $V = R^2$ with basis $+, -$, let $\rho(\beta)$ be the action of a three-strand braid word $\beta$ by the normalised crossings $t = q\check R$ and $t^{-} = t - (q^2 - 1)$ (which is $q^2 t^{-1}$ when $q$ is a unit), where $\check R$ is $q$ on $++$ and $--$ and $\left(\begin{smallmatrix} 0 & 1 \\ 1 & q - q^{-1}\end{smallmatrix}\right)$ on the middle pair. For a weight $w$ let $S_w(\beta) = \operatorname{tr}(P_w\, q^3 K^{\otimes 3} \rho(\beta))$, where $P_w$ projects onto the states of total weight $w = \#{+} - \#{-}$ and $K = \operatorname{diag}(q, q^{-1})$ (so $q^3K^{\otimes 3}$ has entries $q^{w + 3}$).*

1. *For every three-strand braid word $\beta$: $S_1(\beta) = q^2 S_{-1}(\beta)$ and $S_3(\beta) = q^6 S_{-3}(\beta)$ (stated multiplied by $q^6$, so no inverse is needed).*
2. *If $R$ is a linearly (strictly) ordered commutative ring and $q \ne 0$, then $S_1(\beta) S_{-1}(\beta) \ge 0$, and for every family $\beta_1, \dots, \beta_n$ of words*
$$
\prod_k S_1(\beta_k) \cdot \prod_k S_{-1}(\beta_k) \;\ge\; 0 .
$$

Read with the [sector-labelled mass](#def:sector-labelled-mass) as the flavour-resolved quark mass, the mass matrices $\operatorname{diag}(S_1(\beta_k))$ and $\operatorname{diag}(S_{-1}(\beta_k))$ have $\det M_u \cdot \det M_d \ge 0$, so $\arg \det(M_u M_d) = 0$ on this reading whenever the product is nonzero, with no further hypothesis. Unlike single-strand weight-resolved masses, which depend on the strand and can change sign, the sector masses are strand independent. Both rescalings ($q\check R$ and $q^3 K^{\otimes 3}$) are a common power of $q$ on each sector, so ratios and signs are unchanged.
