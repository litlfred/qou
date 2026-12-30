Write $P(\mathbf{c}, z)$ for the left side of the [colour tube cubic](#rem:color-tube-cubic). Its discriminant in $\mathbf{c}$ is

$$
\operatorname{Disc}_{\mathbf{c}} P = -\left(16z^6 + 24z^5 + 35z^4 + 50z^3 + 35z^2 + 24z + 16\right),
$$

and the sextic is irreducible over $\mathbb{Q}$. So the colour roots collide at exactly six branch points $z_c$, which are Galois conjugate. For the irreducibility put $x = 16z$, which makes the sextic a monic polynomial with integer coefficients. Modulo $3$ that polynomial has no factor of degree $1$ or $2$, and modulo $7$ it has no factor of degree $3$.

**Local splitting.** Fix a branch point $z_c$ and label the roots so that $\mathbf{r}_{z_c} = \mathbf{g}_{z_c} = \rho$ is the double root and $\mathbf{b}_{z_c}$ is the simple one. By the sum formula, $\mathbf{b}_{z_c} = -(4z_c+1) - 2\rho$, and

$$
\tfrac{1}{2}\,\partial_{\mathbf{c}}^2 P(\rho, z_c) = 3\rho + 4z_c + 1 = \rho - \mathbf{b}_{z_c}.
$$

Since $\rho$ is a double root, it is fixed by the Galois group of $\overline{\mathbb{Q}}/\mathbb{Q}(z_c)$, so $\rho \in \mathbb{Q}(z_c)$; explicitly, $(4z_c^2 + 2z_c + 4)\,\rho = -(12z_c^3 + 9z_c^2 + 11z_c + 8)$. Moreover $\rho \neq 0$, because the constant term and the linear coefficient have no common zero: $(9 - 18z)(4z^3 + 3z^2 + 2z + 1) + (12z^2 - 3z + 1)(6z^2 + 3z + 1) = 10$. Write $z = z_c + t^2$ for a local parameter $t$. The double root splits as

$$
\mathbf{r}_z = \rho + Ct + O(t^2), \qquad \mathbf{g}_z = \rho - Ct + O(t^2), \qquad C^2 = -\frac{\partial_z P(\rho, z_c)}{\rho - \mathbf{b}_{z_c}},
$$

where $\partial_z P = 4\mathbf{c}^2 + (12z+3)\mathbf{c} + 12z^2 + 6z + 2$.

**The Möbius matrix.** Put $\varpi = \rho / C$. The ratio of the linear truncations is

$$
\frac{\rho + Ct}{\rho - Ct} = \frac{t + \varpi}{-t + \varpi} = \mu_\varpi(t),
$$

the Möbius map of the matrix $M_\varpi$ of the [colour-ratio Möbius matrix lemma](#lem:colour-ratio-mobius-matrix). Hence the colour ratio satisfies $\mathbf{r}_z / \mathbf{g}_z = \mu_\varpi(t) + O(t^2)$. This identification holds to first order in $t$ only; the ratio is not exactly a Möbius function of $t$. Under it, $t = -\varpi$ is the zero of the linear truncation of $\mathbf{r}_z$, $t = 0$ is the branch point itself, where the ratio is $1$, and $t = \varpi$ is the zero of the linear truncation of $\mathbf{g}_z$.

**Field of definition.** Since $\rho$ and $C^2$ lie in $\mathbb{Q}(z_c)$, so does $\varpi^2 = \rho^2 / C^2$. Hence $[\mathbb{Q}(z_c, \varpi) : \mathbb{Q}] \leq 12$.

**Conjugacy class.** By item 4 of the lemma, $M_\varpi$ is parabolic exactly when $\varpi^2 - 6\varpi + 1 = 0$, that is, $\varpi = 3 \pm 2\sqrt{2}$. The normalised squared trace $(\operatorname{tr} M_\varpi)^2 / \det M_\varpi = (\varpi + 2 + \varpi^{-1})/2$ is real only when $\varpi$ is real or $|\varpi| = 1$. Neither happens at a branch point. Eliminating $\rho$ and $z_c$ shows that $y = \varpi^2$ satisfies

$$
  f(y) = 32y^6 - 135y^4 + 100y^2 + 100 = 0 .
$$

This polynomial is positive for every real $y$: with $s = y^2 \geq 0$ it equals $32s\,(s - \tfrac{23}{10})^2 + \tfrac{61}{5}s^2 - \tfrac{1732}{25}s + 100$, and the quadratic part has negative discriminant. So $\varpi^2$ is not real, and neither is $\varpi$. If $|\varpi| = 1$, then $y^{-1} = \bar y$ would be a root of $f$ as well, because $f$ has real coefficients. But $f(y)$ and $y^6 f(y^{-1})$ have no common zero, since a combination of them with integer polynomial coefficients is a nonzero integer. Therefore $M_\varpi$ is loxodromic at every branch point, and the parabolic values $3 \pm 2\sqrt{2}$ are not attained. Numerically, the six values of $\varpi^2$ are $1.54517 \pm 0.07255\,i$, $\pm 0.73878\,i$ and $-1.54517 \pm 0.07255\,i$.
