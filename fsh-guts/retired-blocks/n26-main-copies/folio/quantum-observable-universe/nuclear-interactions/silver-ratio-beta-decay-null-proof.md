The quantity $\Delta(\mathrm{net}) = \mathrm{net}(n) - \mathrm{net}(p)$ is the coordinate sum of the neutron–proton difference element, with $\mathrm{net}(p) = 1 - \tfrac h2$ and $\mathrm{net}(n) = 1 - \tfrac{3h}{2} + \tfrac{h^2}{2}$ ([symbolic neutron $Q$-value](#prop:neutron-qvalue-symbolic)). It is a quadratic polynomial in $h$, so it has at most two zeros, and the whole proposition is the statement of where they are and what happens at each. The work is to find the roots, translate them from $h$ back to $q$, and read off the Hecke relation at the nontrivial root.

**The three forms agree.** Subtracting the two nets gives $\Delta(\mathrm{net}) = \tfrac{h^2}{2} - h = \tfrac{h(h-2)}{2}$. Substituting $h = (q^2-1)/q$ gives $h - 2 = (q^2 - 2q - 1)/q$, hence

$$
  \frac{h(h-2)}{2} = \frac{(q^2-1)(q^2-2q-1)}{2q^2}.
$$

With $\mathfrak{E}_\times = h/2$, $2\,\mathfrak{E}_\times(\mathfrak{E}_\times - 1) = 2\cdot\tfrac h2\cdot\tfrac{h-2}{2} = \tfrac{h(h-2)}{2}$, which is the third form.

**The roots.** A product vanishes exactly when a factor does, so $\Delta(\mathrm{net}) = 0$ if and only if $h = 0$ or $h = 2$, equivalently $\mathfrak{E}_\times \in \{0, 1\}$. These are the solutions of $x^2 = x$, which is the remark that they are the fixed points of squaring. On the aether range $q > 0$ these translate back to $q$. The equation $h = 0$ is $q^2 = 1$, whose positive root is $q = 1$. The equation $h = 2$ is $q^2 - 2q - 1 = 0$, with roots $q = 1 \pm \sqrt2$. Of these, $1 - \sqrt2 < 0$ lies outside the range, leaving the silver mean $q = 1 + \sqrt2$.

**Item 1: the Hecke relation at the silver mean.** At $h = 2$ the relation $\sigma^2 = h\sigma + 1$ reads $\sigma^2 = 2\sigma + 1$. The eigenvalues of $\sigma$ in any representation are roots of $x^2 - 2x - 1$, namely $1 \pm \sqrt2$. In general they are $q$ and $-q^{-1}$, and at $q = 1 + \sqrt2$ one has $-q^{-1} = -(\sqrt2 - 1) = 1 - \sqrt2$, so the eigenvalues are the silver mean and its conjugate. For general $q$ the second eigenvalue $-q^{-1}$ is unrelated to the conjugate $2 - q$ of $q$ about $1$; the equation $-q^{-1} = 2 - q$ is again $q^2 - 2q - 1 = 0$, so the two coincide exactly at the silver mean.

**Item 2: the two nets coincide.** At $h = 2$, $\mathrm{net}(p) = 1 - 1 = 0$ and $\mathrm{net}(n) = 1 - 3 + 2 = 0$. Both nets vanish, and the coordinate sum no longer separates the two nucleons. This is item 2, and it is the same statement as $\Delta(\mathrm{net}) = 0$ seen one nucleon at a time.

**The mass-formula remarks.** With $\hbar_q = 1 - q^{-1}$, the root $q = 1$ gives $\hbar_q = 0$, so a term $\mathrm{Vol}/\hbar_q^2$ has a vanishing denominator there. At $q = 1 + \sqrt2$, $q^{-1} = \sqrt2 - 1$ and $\hbar_q = 2 - \sqrt2$, so $\hbar_q^2 = 6 - 4\sqrt2$, a positive number below $1$. As $q \to \infty$, $\hbar_q \to 1$ and $\mathrm{Vol}/\hbar_q^2 \to \mathrm{Vol}$; at roots of unity $|q| = 1$, whereas the silver mean has $|q| = 1 + \sqrt2$, so the two limits are taken at different places.
