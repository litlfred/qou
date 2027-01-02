Let $R$ be a commutative ring, let $q \in R$ be a unit, and let $h = q - q^{-1}$. Model a crystal as one excitation hopping on three lattice sites $e_0, e_1, e_2$. The generators of $H_3(R, q)$ act by

$$
  \sigma_i e_i = e_{i+1}, \qquad \sigma_i e_{i+1} = e_i + h\, e_{i+1}, \qquad \sigma_i e_j = q\, e_j \quad (j \notin \{i, i+1\}).
$$

This is the permutation module of $H_3(R, q)$. Translation by one site is $T = \sigma_0\sigma_1$. The :refterm[photon]{#photon} $\gamma = 1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1}$ acts on states $\psi \in \mathrm{End}(R^3)$ by the elastic collision $\psi \mapsto \gamma\psi\gamma^{-1}$, as a :refterm[probe increment]{#meqou-foundations:probe-increment} does. The observable is the trace $\operatorname{tr}\psi$.

Let $v = (1, q, q^2)$, so that $v$ has amplitude $q^j$ at site $j$. Let $N = v v^{\mathsf T}$ and $\mathcal{I}(\psi) = \operatorname{tr}(N\psi)$. Then the following hold.

1. Every photon has $v$ as an eigenvector, with eigenvalue $c(\gamma) = 1 + q\varphi_0 + q\varphi_1 + \varphi_{01}$.
2. Every elastic photon collision preserves $\mathcal{I}$ exactly, for every coupling and every state.
3. $\mathcal{I}$ is not a function of the observable. On a diagonal state with site occupations $n_0, n_1, n_2$,

$$
  \mathcal{I} - \operatorname{tr}\psi = h\,\bigl(q\,n_1 + q(1 + q^2)\,n_2\bigr),
$$

  so the structure the observable misses starts at order $h^1$.
4. If $c(\gamma) = 0$, the photon annihilates $v$ and has no inverse, so it defines no elastic collision. If $h$ is nilpotent and the couplings lie in $hR$, every photon is invertible.
5. $T v = q^2 v$ and $(T - q^2)(T^2 + T + 1) = 0$. The Bloch phase $q^2$ of $v$ equals a band momentum exactly when $1 + q^2 + q^4 = 0$, and then $N^2 = 0$.

The photon does not conserve lattice momentum within the band: $\sigma_0\sigma_1^{-1}$ does not commute with $T$. Only the split between $v$ and the band is conserved.
