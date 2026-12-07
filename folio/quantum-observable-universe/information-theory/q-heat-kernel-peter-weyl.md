The :refterm[categorical Fourier transform]{#categorical-fourier} sorts the $q$-heat equation by the Peter--Weyl isotypic components of $\mathbf{Rep}(\mathrm{SU}_q(2))$, indexed by the irreducible Wedderburn blocks $V_\lambda$ of the Hecke algebra $H_n(q)$, equivalently by partitions $\lambda \vdash n$. On each block the Reeb part of the $q$-Laplacian has an explicit eigenvalue $\mu_\lambda(q)$; the resulting spectral decomposition of the $q$-heat kernel is the [Peter--Weyl heat-kernel conjecture](#conj:q-heat-kernel-spectral-decomposition).

**Explicit content-Casimir formula.** Given a partition $\lambda \vdash n$ with cell contents $c(\square) = j - i$, the Reeb-spin eigenvalue on $V_\lambda$ is
$$
  \mu_\lambda(q) = \sum_{\square \in \lambda}  [c(\square)]_q \, [c(\square) + 1]_q,
$$
where $[k]_q = (q^k - q^{-k})/(q - q^{-1})$ is the [symmetric $q$-integer](#def:q-step), and $q - q^{-1}$ is the two-sided $q$-step. It is the eigenvalue on $V_\lambda$ of the Reeb-holonomy Laplacian
$$
  \Delta_\xi^{(q)} = (q - q^{-1})^{-2} \sum_{k=0}^{n-1} \bigl( q\,H_k + q^{-1} H_k^{-1} - (q + q^{-1}) \bigr), \qquad H_k = (\Delta^2_{k-1})^{-1}\Delta^2_k,
$$
where $\Delta^2_k$ is the full twist of the first $k+1$ strands. Each $H_k$ is the $k$-th Jucys--Murphy element of $H_n(q)$, and $\Delta_\xi^{(q)}$ is central. Each summand is a symmetric second difference whose step is the logarithmic [$q$-step](#def:q-step) $\ln q$, and as $q \to 1$ the operator tends to $\sum_k X_k(X_k+1)$, where $X_k$ are the classical Jucys--Murphy elements. So $\Delta_\xi^{(q)}$ is the finite-step form of the Reeb Laplacian $\mathcal{L}_\xi^*\mathcal{L}_\xi$, with a half-integer shift. The Reeb part of $\Delta_q$ enters with weight $1$, not $\hbar_q^2$: on a mode with no horizontal derivative, $d_q$ and $\delta_q$ reduce to $d$ and $\delta$, because $q^{-1} + \hbar_q = 1$. The classical-core and cross-coupling terms of [the three-term expansion of the $q$-Laplacian](#rem:q-laplacian-expansion) act on such modes as well, and the three coefficients sum to $(q^{-1} + \hbar_q)^2 = 1$. The spatial part contributes a separate eigenvalue $q^{-2}|\mathbf{k}|^2$, dependent on the spatial wavenumber $\mathbf{k}$.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real- or complex-analytic constructs. Any categorical identities remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.
