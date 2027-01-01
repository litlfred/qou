Recast the confinement operator selection as a linear program over the NF basis of $H_3(q)$. This connects the categorical minimum-action principle to linear programming, and it shows what the program alone can and cannot select.

**Primal program (operator selection)**

*Let $q > 1$, let $z > 0$ be the Markov parameter, and let $b_1 = \gamma = 1, b_2 = \sigma_0, b_3 = \sigma_1, b_4 = L_+, b_5 = L_-, b_6 = e^-$ be the NF basis of $H_3(q)$. For quark types $(f_1, f_2, f_3)$ the confinement program for $\Phi = \sum_{i=1}^{6} x_i b_i$ is:*

$$
  \min_x \quad \sum_{i=1}^{6} t_i \cdot x_i
  \qquad (\text{minimize Markov trace})
$$

*subject to:*

$$
  \sum_{i=1}^{6} x_i = n_{\mathrm{target}}
  \qquad (\text{net constraint})
$$

$$
  \sum_{j=1}^{6} G_{ij} x_j \geq 0
  \quad \forall\, i
  \qquad (\text{Frobenius positivity})
$$

$$
  x_i \geq -M \quad \forall\, i
  \qquad (\text{boundedness})
$$

*where $t_i = \mathrm{tr}_M(b_i)$ are the Markov traces of the basis elements, $G_{ij} = \mathrm{tr}_M(b_i b_j)$ is the Frobenius Gram matrix, $n_{\mathrm{target}} \ge 0$ is the invariant net demand of the state, and $M \ge 0$ is a constant.*

The objective $\sum t_i x_i = \mathrm{tr}_M(\Phi)$ is the categorical action. The Frobenius positivity constraint $Gx \geq 0$ ensures that $\Phi$ pairs non-negatively with all basis elements.

**What the program decides**

*With the data above:*

1. *For every $z > 0$ the program is feasible: $x = n_{\mathrm{target}}\,e_1$, that is $\Phi = n_{\mathrm{target}}\cdot 1$, satisfies every constraint.*
2. *For every $z$, the objective is bounded below by $0$ on the feasible set, since $\mathrm{tr}_M(\Phi) = (Gx)_1 \ge 0$.*
3. *At $z = q^3/(q^2+1)$ the optimal value is $0$ as soon as $M \ge n_{\mathrm{target}}\,q^2/\bigl((q-1)(q^2-q+1)\bigr)$. It is attained at the normalised sign element $x^* = n_{\mathrm{target}}\,y/(\mathbf{1}^{\mathsf T} y)$ with $y_w = (-q)^{-\ell(w)}$, and a feasible point is optimal exactly when its Markov trace is $0$.*

So the program alone does not select the Borromean braid $\mathcal{B}_3$: its normal form $\mathrm{NF}(\mathcal{B}_3)$ is optimal at $z = q^3/(q^2+1)$ only if $\mathrm{tr}_M(\mathcal{B}_3) = 0$. The topological constraint on the braid is a separate input.

The dual program and what LP duality adds are in [The dual of the confinement linear program](#rem:confinement-lp-dual); the bilinear version is [Quadratic extension of the confinement program](#rem:confinement-lp-quadratic).
