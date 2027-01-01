**The idea.** The operators $\alpha + \beta\sigma_0$ form a two-dimensional space, and the two conditions, Markov normalisation and $V = 0$, are two linear equations in $(\alpha, \beta)$. So an annihilator exists and is unique exactly when the $2 \times 2$ system is non-singular. Its determinant is the same quantity $1 - z^2 + hz$ that measures how far $z$ is from satisfying Markov stabilisation at the generator itself, and at $z = q^3/(q^2+1)$ that quantity is never zero.

**Step 1: the inverse generator.** The Hecke relation $\sigma_0^2 = h\sigma_0 + \mathbf{1}$ says $\sigma_0(\sigma_0 - h) = \mathbf{1}$, so $\sigma_0^{-1} = \sigma_0 - h$. This lets the atom $[e, \mathfrak{p}] = \sigma_0^{-1}$ be written in the basis $\{\mathbf{1}, \sigma_0\}$.

**Step 2: the two equations.** Normalisation is linear in $X$: $\mathrm{tr}_M(\alpha + \beta\sigma_0) = \alpha + \beta z = 1$. For the volume, $X\sigma_0^{-1} = \alpha(\sigma_0 - h) + \beta\,\sigma_0\sigma_0^{-1} = \alpha(\sigma_0 - h) + \beta$, so $V = \alpha(z - h) + \beta = 0$. In matrix form,

$$
  \begin{pmatrix} 1 & z \\ z - h & 1 \end{pmatrix}
  \begin{pmatrix} \alpha \\ \beta \end{pmatrix}
  =
  \begin{pmatrix} 1 \\ 0 \end{pmatrix}.
$$

**Step 3: solvability.** The determinant is $1 - z(z - h) = 1 - z^2 + hz$. If it is non-zero, Cramer's rule gives the unique solution $\alpha = 1/(1 - z^2 + hz)$ and $\beta = -(z - h)/(1 - z^2 + hz)$. If it is zero, the second row is $(z-h)$ times the first, because $z(z-h) = 1$; the system then reads $\alpha + \beta z = 1$ and $(z-h)(\alpha + \beta z) = 0$, which is inconsistent since $z - h \neq 0$ when $z(z-h) = 1$. So no annihilator exists in that case, which proves the equivalence.

**Step 4: the value at $z = q^3/(q^2+1)$.** Here $1 - z^2 + hz$ is minus the stabilisation defect computed in [Markov stabilisation needs a fresh generator](#prop:markov-stabilisation-needs-a-fresh-generator):

$$
  1 - z^2 + hz \;=\; \frac{(q^2 - q + 1)(q^2 + q + 1)}{(q^2+1)^2} \;=\; \frac{q^4 + q^2 + 1}{(q^2+1)^2}.
$$

Both quadratics are $(q \pm \tfrac12)^2 + \tfrac34 > 0$, so the determinant is positive for every $q > 0$ and the annihilator exists. A direct computation gives $z - h = \dfrac{q^4 - (q^2 - 1)(q^2 + 1)}{q(q^2+1)} = \dfrac{1}{q(q^2+1)}$, and Cramer's rule then yields the stated $\alpha$ and $\beta$. As a check, $\alpha + \beta z = \bigl((q^2+1)^2 - q^2\bigr)/(q^4 + q^2 + 1) = 1$.

The step that makes the bare atom unstable is therefore the same algebraic fact that makes Markov stabilisation fail at a repeated generator: in both cases $z = q^3/(q^2+1)$ stays off the curve $z^2 = hz + 1$.
