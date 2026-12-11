Recast the confinement operator selection as a linear program over the NF basis of $H_3(q)$. This connects the categorical minimum-action principle to standard LP duality theory, and it shows what the program alone can and cannot select.

## Primal program (operator selection)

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

## Dual program (deficit satisfaction)

The dual of the primal, with $y_0$ free for the net constraint and $y_i \ge 0$ for the positivity constraints, is:

$$
  \max_y \quad n_{\mathrm{target}} \cdot y_0 \;-\; M \sum_{j=1}^{6} \Bigl(t_j - y_0 - \sum_{i=1}^{6} G_{ij} y_i\Bigr)
$$

*subject to:*

$$
  y_0 + \sum_{i=1}^{6} G_{ij} y_i \leq t_j
  \quad \forall\, j
$$

$$
  y_i \geq 0 \quad \forall\, i \geq 1
$$

The dual variable $y_0$ is the shadow price of the net constraint. The dual variables $y_i$ are the shadow prices of the Frobenius positivity constraints, and the slack $t_j - y_0 - \sum_i G_{ij} y_i$ is the shadow price of the bound $x_j \ge -M$.

## What the program decides

*With the data above:*

1. *The program is feasible: $x = n_{\mathrm{target}}\,e_1$, that is $\Phi = n_{\mathrm{target}}\cdot 1$, satisfies every constraint.*
2. *The objective is bounded below by $0$ on the feasible set, since $\mathrm{tr}_M(\Phi) = (Gx)_1 \ge 0$. Hence the primal has an optimal solution, the dual has one too, and the two optimal values are equal.*
3. *At $z = q^3/(q^2+1)$ the optimal value is $0$ as soon as $M \ge n_{\mathrm{target}}\,q^2/\bigl((q-1)(q^2-q+1)\bigr)$. It is attained at the normalised sign element $x^* = n_{\mathrm{target}}\,y/(\mathbf{1}^{\mathsf T} y)$ with $y_w = (-q)^{-\ell(w)}$, and a feasible point is optimal exactly when its Markov trace is $0$.*

So the program alone does not select the Borromean braid $\mathcal{B}_3$: its normal form $\mathrm{NF}(\mathcal{B}_3)$ is optimal at $z = q^3/(q^2+1)$ only if $\mathrm{tr}_M(\mathcal{B}_3) = 0$. The topological constraint on the braid is a separate input. Because the program is linear and its feasible set is convex, every local minimum is a global one, so there is no separate local-minimum regime.

## Quadratic extension

When the interaction involves a bilinear Frobenius pairing $\langle \Phi, K \rangle_F = x^T G y$, the optimization becomes a quadratic program:

$$
  \min_{x} \quad x^T G y
  \qquad \text{s.t.} \quad
  \mathbf{1}^T x = n_1, \quad
  \mathbf{1}^T y = n_2, \quad
  Gx \geq 0
$$

When $y$ is fixed, $x^T G y$ is linear in $x$, reducing to a standard LP. When both $x$ and $y$ vary, the objective is bilinear with **degenerate** $G$ — at $z = q^3/(q^2+1)$ the Markov–Gram form has a one-dimensional radical (the $(1^3)$ block), so the quadratic program is posed on the quotient rather than on the full NF span (on the star pairing $\mathrm{tr}_M(b_i b_j^*)$ the form is positive semidefinite with signature $(5,0,1)$, whereas the bilinear pairing $\mathrm{tr}_M(b_i b_j)$ is indefinite). **Open scope.** Whether the cone constraint $G x \geq 0$ above is imposed on the full six-dimensional NF span or on the radical quotient matches the open boundary of Term 4 of the six-term mass identity. The nuclear assembly step fixes $y = \mathrm{NF}(\mathfrak{N}_{k+1})$ and solves the resulting LP.
