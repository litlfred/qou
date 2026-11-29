**Proof.** The factor $C(n,q)$ is common to both braids and non-zero for $q > 0$, since $-q^{1/2} - q^{-1/2} < 0$; it cancels in the ratio. The writhe factors give
$(-q^{-3/2})^{-w(\beta_1)}/(-q^{-3/2})^{-w(\beta_2)} = (-q^{-3/2})^{w(\beta_2) - w(\beta_1)}$, which equals $1$ when the writhes agree. Hence

$$
  \frac{J_{K_1}}{J_{K_2}}
  = \frac{C\,(-q^{-3/2})^{-w(\beta_1)}\,\mathrm{tr}_M(\beta_1)}{C\,(-q^{-3/2})^{-w(\beta_2)}\,\mathrm{tr}_M(\beta_2)}
  = (-q^{-3/2})^{\,w(\beta_2) - w(\beta_1)}\,\frac{\mathrm{tr}_M(\beta_1)}{\mathrm{tr}_M(\beta_2)}.
$$

The Gram matrix $G_{ij} = \mathrm{tr}_M(b_i b_j)$, the cost vector $t_k = \mathrm{tr}_M(b_k)$ and the LP built from them involve $\mathrm{tr}_M$ alone, so neither $C(n,q)$ nor the writhe factor enters them. $\square$
