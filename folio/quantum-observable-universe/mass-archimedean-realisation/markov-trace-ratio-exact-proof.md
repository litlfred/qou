The value $J_\beta(q)$ is the Markov trace of the braid $\beta$ times two correction factors: $C(n, q)$, which depends only on the strand count, and the framing factor $(-q^{-3/2})^{-w(\beta)}$, which depends only on the writhe. No property of the Markov parameter is used. In a ratio the first cancels outright and the second leaves a power of $-q^{-3/2}$ measured by the difference of writhes; this is the whole content of the first claim.

For $q > 0$ the base $-q^{1/2} - q^{-1/2}$ is strictly negative, so $C(n, q) \neq 0$; together with $\mathrm{tr}_M(\beta_2) \neq 0$ this makes $J_{\beta_2} \neq 0$ and the ratio defined. Writing both values out,

$$
  \frac{J_{\beta_1}}{J_{\beta_2}}
  = \frac{C\,(-q^{-3/2})^{-w(\beta_1)}\,\mathrm{tr}_M(\beta_1)}{C\,(-q^{-3/2})^{-w(\beta_2)}\,\mathrm{tr}_M(\beta_2)}
  = (-q^{-3/2})^{\,w(\beta_2) - w(\beta_1)}\,\frac{\mathrm{tr}_M(\beta_1)}{\mathrm{tr}_M(\beta_2)},
$$

since the common factor $C$ cancels and the two framing powers combine into one. When the writhes agree the remaining power is $(-q^{-3/2})^0 = 1$.

For the second claim, $G$ and $t$ are defined from $\mathrm{tr}_M$ alone, so neither $C(n, q)$ nor any writhe factor enters them. Multiplying $\mathrm{tr}_M$ by $c > 0$ multiplies every $G_{ij}$ and every $t_k$ by $c$, and a common factor cancels in every ratio.

In the linear programme the trace enters twice, through the cost $t \cdot x$ and through the positivity constraints $Gx \ge 0$; the net constraint and the box do not involve it. The inequalities $cGx \ge 0$ and $Gx \ge 0$ have the same solutions, so the feasible points are the same, and $c\,(t\cdot x)$ is smallest where $t \cdot x$ is. On the dual side the equation $y_0 + \sum_i G_{ij} y_i + w_j = t_j$ multiplied by $c$ reads
$$
  c\,y_0 + \sum_i (c\,G_{ij})\, y_i + c\,w_j = c\,t_j ,
$$
which is the dual equation of the rescaled programme at the point $(c\,y_0, y, c\,w)$. The factor $c$ is absorbed by the matrix in the middle term, which is why $y$ does not move while $y_0$ and $w$ do. The sign conditions are kept because $c > 0$, and the dual value $n_{\mathrm{target}}\,y_0 - M\sum_j w_j$ is multiplied by $c$, so optimal points correspond to optimal points. $\square$
