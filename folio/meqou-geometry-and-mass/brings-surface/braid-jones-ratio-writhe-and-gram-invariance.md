*Let $R$ be a strictly ordered commutative ring, let $s \in R^\times$ be a unit with $s^2 + 1 \in R^\times$ (representing $s^2 = q$), and for a braid $\beta \in B_n$ with writhe $w(\beta)$ and trace value $t_\beta = \mathrm{tr}_M(\beta)$ write the framed braid value*

$$
  J_\beta(s) = C(n, s)\,(-s^{-3})^{-w(\beta)}\,t_\beta,
  \qquad
  C(n, s) = (-s - s^{-1})^{n-1}.
$$

*For any $\beta_1, \beta_2 \in B_n$ with $t_{\beta_2} \in R^\times$,*

$$
  J_{\beta_1}(s)\, t_{\beta_2} = (-s^{-3})^{\,w(\beta_2) - w(\beta_1)}\, t_{\beta_1}\, J_{\beta_2}(s),
  \qquad
  \frac{J_{\beta_1}(s)}{J_{\beta_2}(s)} = (-s^{-3})^{\,w(\beta_2) - w(\beta_1)}\, \frac{t_{\beta_1}}{t_{\beta_2}},
$$

*and in particular $J_{\beta_1}(s)/J_{\beta_2}(s) = t_{\beta_1}/t_{\beta_2}$ whenever $w(\beta_1) = w(\beta_2)$. The identity holds independently of the Markov parameter of $\mathrm{tr}_M$.*

*Moreover, replacing $\mathrm{tr}_M$ by $c\,\mathrm{tr}_M$ for any unit $c > 0$ in $R$ multiplies the Gram matrix $G_{ij} = \mathrm{tr}_M(b_i b_j)$ and cost vector $t_k = \mathrm{tr}_M(b_k)$ by $c$, leaving every ratio among entries of $G$ and $t$ invariant. In any linear programme with cost $t \cdot x$ and positivity constraints $G x \ge 0$, the feasible set and primal minimisers are unchanged, and $(y_0, y, w)$ is dual-optimal before rescaling if and only if $(c y_0, y, c w)$ is dual-optimal after rescaling.*
