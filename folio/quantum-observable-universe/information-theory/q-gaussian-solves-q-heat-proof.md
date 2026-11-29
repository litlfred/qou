One decomposes $\Delta_q$ into its three components:

$$
  \Delta_q \;=\; q^{-2} \Delta
  + q^{-1}(1 - q^{-1})\,\mathfrak{C}
  + (1 - q^{-1})^2\,\Delta_\xi.
$$

The operator $\mathfrak{C}$ is the Coriolis cross-coupling and $\Delta_\xi$ is the pure Reeb-spin Laplacian. Both $\mathfrak{C}$ and $\Delta_\xi$ contain at least one factor of $\mathcal{L}_\xi$ or $\iota_\xi$.

The Gaussian $G_q$ depends only on the base coordinates $x \in M$, not on the Reeb-fibre direction. Therefore,

$$
  \mathcal{L}_\xi G_q = 0,
  \qquad
  \iota_\xi G_q = 0.
$$

Both the Coriolis and spin contributions vanish on $G_q$:

$$
  -\Delta_q G_q \;=\; -q^{-2} \Delta G_q \;=\; q^{-2} \nabla^2 G_q.
$$

Here $\nabla^2 = \sum \partial_i^2$ is the non-positive analyst's Laplacian and $\Delta = -\nabla^2$ is the non-negative Hodge Laplacian. Direct differentiation yields

$$
  \partial_t G_q \;=\; G_q \left(
    -\frac{n}{2t} + \frac{q^2 |x|^2}{4t^2}
  \right),
  \quad
  \nabla^2 G_q \;=\; G_q \left(
    -\frac{n q^2}{2 t} + \frac{q^4 |x|^2}{4 t^2}
  \right).
$$

Multiplying the second equation by $q^{-2}$ yields the first. Hence $\partial_t G_q = -\Delta_q G_q$. The initial-data condition $G_q(t,\cdot) \to \delta_0$ as $t \downarrow 0$ follows from standard properties of the Gaussian heat kernel.

**Existence at arbitrary $q > 0$.** The formula for $G_q$ defines a classical Gaussian, $\exp(-q^2|x|^2/4t) = \exp(-|x|^2/2\sigma^2)$, with variance $\sigma^2 = 2t/q^2$ in each coordinate. It is convergent and strictly positive for every $q > 0$ and $t > 0$. $\square$
