*Let $R$ be a commutative ring and $A$ an $R$-algebra. Let $\sigma_0, \sigma_1, \sigma_2, p_0, p_1, p_2, V \in A$ with $\sigma_a^2 = 1$, $\sigma_a\sigma_b = -\sigma_b\sigma_a$ for $a \ne b$, every $\sigma_a$ commuting with every $p_b$ and with $V$, and $p_ap_b = p_bp_a$. Put*
$$
  d_a = [p_a, V], \qquad e_a = [p_a, d_a], \qquad P^2 = \sum_a p_a^2, \qquad \boldsymbol{\sigma}\cdot\mathbf{p} = \sum_a \sigma_a p_a ,
$$
$$
  \mathrm{SO} = \sigma_0\sigma_1(d_0p_1 - d_1p_0) + \sigma_0\sigma_2(d_0p_2 - d_2p_0) + \sigma_1\sigma_2(d_1p_2 - d_2p_1).
$$
*Let $j, k, \varepsilon \in R$ with $k^2 = 0$, and let $\phi \in A$ satisfy*
$$
  \varepsilon\,\phi = (V + j P^2)\,\phi - 2k\,(\boldsymbol{\sigma}\cdot\mathbf{p})(\varepsilon - V)(\boldsymbol{\sigma}\cdot\mathbf{p})\,\phi .
$$
*Then $\psi = (1 + kP^2)\,\phi$ satisfies $\varepsilon\,\psi = H\psi$ with*
$$
  H = V + jP^2 - 2kj\,P^4 - k\sum_a e_a + 2k\,\mathrm{SO}.
$$

The hypothesis on $\phi$ is [the large-component equation](#prop:dirac-coulomb-large-component) with its remainder dropped, and $k^2 = 0$ says that the computation keeps first order in $k$ and nothing beyond, exactly. Two things happen in the proof: the energy $\varepsilon$ is removed from the correction term, and the rescaling $1 + kP^2$ makes the result one Hamiltonian $H$, with the four terms that physics names kinetic, mass-velocity, Darwin and spin-orbit.

**Physical reading (not part of the statement).** Take $j = 1/(2m)$, $k = 1/(8m^2c^2)$, $p_a = -i\hbar\,\partial_a$ and $V$ the Coulomb potential, and keep the first order in $1/c^2$. Then $d_a = -i\hbar\,\partial_aV$ and $e_a = -\hbar^2\,\partial_a^2V$, so the four terms of $H$ are $\mathbf{p}^2/(2m)$, the mass-velocity term $-\mathbf{p}^4/(8m^3c^2)$, the Darwin term $\hbar^2\nabla^2V/(8m^2c^2)$ and, with $\sigma_0\sigma_1 = i\sigma_2$ and cyclically, the spin-orbit term $\hbar\,\boldsymbol{\sigma}\cdot(\nabla V \times \mathbf{p})/(4m^2c^2)$: the Foldy–Wouthuysen Hamiltonian \cite{foldy-wouthuysen1950}. The rescaling $1 + kP^2$ is the one that keeps the norm of the full spinor at this order.

**Proof.** *The square of $\boldsymbol{\sigma}\cdot\mathbf{p}$.* The square of a Clifford Dirac operator is the sum of squares plus $\sigma_a\sigma_b$ times the commutators $[p_a, p_b]$ ([the spin factor two](#prop:dirac-square-spin-factor)). The momenta commute, so $(\boldsymbol{\sigma}\cdot\mathbf{p})^2 = P^2$.

*The sandwich: spin-orbit.* Expanding $(\boldsymbol{\sigma}\cdot\mathbf{p})V(\boldsymbol{\sigma}\cdot\mathbf{p})$ and moving each $\sigma$ to the left, past momenta and $V$, the $(a, b)$ term is $\sigma_a\sigma_b\,p_aVp_b$. The diagonal terms give $\sum_a p_aVp_a$. By anticommutation, the $(a,b)$ and $(b,a)$ terms combine to $\sigma_a\sigma_b(p_aVp_b - p_bVp_a)$. Writing $p_aV = Vp_a + d_a$ and using $p_ap_b = p_bp_a$ turns this into $\sigma_a\sigma_b(d_ap_b - d_bp_a)$. So $(\boldsymbol{\sigma}\cdot\mathbf{p})V(\boldsymbol{\sigma}\cdot\mathbf{p}) = \sum_a p_aVp_a + \mathrm{SO}$. As with the spin factor, the curvature-like term appears only because the $\sigma$'s anticommute.

*The Darwin split.* For one $a$, $p_a^2V = p_aVp_a + p_ad_a$ and $Vp_a^2 = p_aVp_a - d_ap_a$. Adding gives $p_a^2V + Vp_a^2 = 2\,p_aVp_a + e_a$. Summed over $a$: $2\sum_a p_aVp_a = P^2V + VP^2 - \sum_a e_a$.

*Removing the energy.* Since $(\boldsymbol{\sigma}\cdot\mathbf{p})^2 = P^2$ and $\varepsilon$ is a scalar, $(\boldsymbol{\sigma}\cdot\mathbf{p})(\varepsilon - V)(\boldsymbol{\sigma}\cdot\mathbf{p}) = \varepsilon P^2 - (\boldsymbol{\sigma}\cdot\mathbf{p})V(\boldsymbol{\sigma}\cdot\mathbf{p})$. In the term $2k\,\varepsilon P^2\phi = 2k\,P^2(\varepsilon\phi)$, replace $\varepsilon\phi$ by the right side of the hypothesis. The part that carries a second factor $k$ vanishes, because $k^2 = 0$. What is left is $\varepsilon\phi = H_1\phi$ with
$$
  H_1 = V + jP^2 - 2k\,P^2(V + jP^2) + 2k\,(\boldsymbol{\sigma}\cdot\mathbf{p})V(\boldsymbol{\sigma}\cdot\mathbf{p}).
$$

*Rescaling.* $H_1$ is not yet symmetric: $P^2$ stands to the left of $V$ in its term $-2kP^2V$. Put $\Omega = 1 + kP^2$. Then $\varepsilon\psi = \Omega(\varepsilon\phi) = \Omega H_1\phi$. Expand $\Omega H_1$ and $H\Omega$, drop every term with $k^2$, and replace $2k(\boldsymbol{\sigma}\cdot\mathbf{p})V(\boldsymbol{\sigma}\cdot\mathbf{p})$ by $k(P^2V + VP^2 - \sum_a e_a) + 2k\,\mathrm{SO}$, using the sandwich and the Darwin split. The $P^2V$ terms cancel: $-2k$ from $H_1$, $+k$ from the rescaling and $+k$ from the Darwin split. The $VP^2$ term from the Darwin split is the term $V \cdot kP^2$ of $H\Omega$, and the $P^4$ terms agree, $-2kj + kj$ on the left and $-2kj + kj$ on the right. So $\Omega H_1 = H\Omega$, and $\varepsilon\psi = H\Omega\phi = H\psi$. $\square$
