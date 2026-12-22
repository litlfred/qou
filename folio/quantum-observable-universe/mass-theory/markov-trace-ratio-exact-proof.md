The value $J_\beta(q)$ is the Markov trace of the braid $\beta$ times two correction factors: $C(n, q)$, which depends only on the strand count, and the framing factor $(-q^{-3/2})^{-w(\beta)}$, which depends only on the writhe. No property of the Markov parameter is used. In a ratio the first cancels outright and the second leaves a power of $-q^{-3/2}$ measured by the difference of writhes; this is the whole content of the first claim.

For $q > 0$ the base $-q^{1/2} - q^{-1/2}$ is strictly negative, so $C(n, q) \neq 0$; together with $\mathrm{tr}_M(\beta_2) \neq 0$ this makes $J_{\beta_2} \neq 0$ and the ratio defined. Writing both values out,

$$
  \frac{J_{\beta_1}}{J_{\beta_2}}
  = \frac{C\,(-q^{-3/2})^{-w(\beta_1)}\,\mathrm{tr}_M(\beta_1)}{C\,(-q^{-3/2})^{-w(\beta_2)}\,\mathrm{tr}_M(\beta_2)}
  = (-q^{-3/2})^{\,w(\beta_2) - w(\beta_1)}\,\frac{\mathrm{tr}_M(\beta_1)}{\mathrm{tr}_M(\beta_2)},
$$

since the common factor $C$ cancels and the two framing powers combine into one. When the writhes agree the remaining power is $(-q^{-3/2})^0 = 1$.

For the second claim, the Gram matrix $G_{ij} = \mathrm{tr}_M(b_i b_j)$, the cost vector $t_k = \mathrm{tr}_M(b_k)$ and the LP built from them are defined from $\mathrm{tr}_M$ alone, so neither $C(n, q)$ nor any writhe factor enters them; the framing correction that is not global in $J_\beta$ never appears. What remains is the overall normalisation of $\mathrm{tr}_M$ itself. Rescaling $\mathrm{tr}_M$ by a constant $c > 0$ multiplies every $G_{ij}$ and $t_k$ by $c$, so every ratio of them is unchanged. Scaling the cost vector of a linear programme by $c > 0$ does not move its optimal point and multiplies the optimal dual $y^*$ by $c$, so the optimality conditions hold for the rescaled data exactly when they hold for the original. $\square$
