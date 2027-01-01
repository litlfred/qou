> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:prop:braid-jones-ratio-writhe-and-gram-invariance](#meqou-geometry-and-mass:prop:braid-jones-ratio-writhe-and-gram-invariance); here we record its Standard Model reading.

*Let $q > 0$ be real, let $\beta_1, \beta_2 \in B_n$ with $\mathrm{tr}_M(\beta_2) \neq 0$, and for a braid $\beta \in B_n$ write $J_{\beta}(q) = C(n, q)\,(-q^{-3/2})^{-w(\beta)}\,\mathrm{tr}_M(\beta)$ with $C(n, q) = (-q^{1/2} - q^{-1/2})^{n-1}$ and $w(\beta)$ the writhe. Then*

$$
  \frac{J_{\beta_1}(q)}{J_{\beta_2}(q)}
  \;=\;
  (-q^{-3/2})^{\,w(\beta_2) - w(\beta_1)}\,
  \frac{\mathrm{tr}_M(\beta_1)}{\mathrm{tr}_M(\beta_2)},
$$

*and in particular $J_{\beta_1}/J_{\beta_2} = \mathrm{tr}_M(\beta_1)/\mathrm{tr}_M(\beta_2)$ when $w(\beta_1) = w(\beta_2)$. The identity holds whatever the value of the Markov parameter of $\mathrm{tr}_M$. The number $J_{\beta}(q)$ is attached to the braid $\beta$: it is not in general an invariant of the closure of $\beta$.*

*Replacing $\mathrm{tr}_M$ by $c\,\mathrm{tr}_M$ with $c > 0$ multiplies the Gram matrix $G_{ij} = \mathrm{tr}_M(b_i \cdot b_j)$ and the cost vector $t_k = \mathrm{tr}_M(b_k)$ by $c$, so the ratios among the entries of $G$ and $t$ do not change. In the [operator-selection linear programme](#prop:operator-selection-lp) the feasible points and the minimisers do not change either, and $(y_0, y, w)$ is dual-optimal before the change exactly when $(c\,y_0,\, y,\, c\,w)$ is dual-optimal after it: the prices of the net constraint and of the box are multiplied by $c$, and the prices $y$ of the positivity constraints stay the same.*
