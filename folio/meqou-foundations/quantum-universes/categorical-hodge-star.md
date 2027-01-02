Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) with an [invariant integral](#def:quantum-universe) $\int_A$, whose category $\mathbf{C}$ is preadditive with biadditive $\otimes$, and let $R := \mathrm{End}_{\mathbf{C}}(\emptystrand)$, a commutative ring, with higher differential forms $\Omega^k(A)$ ([higher forms](#def:higher-forms)). The **:defterm[categorical Hodge star]{#categorical-hodge-star}** is the map $\star \colon \Omega^k(A) \to \Omega^{n-k}(A)$ defined by

$$
  \alpha \wedge \star \beta
  = \int_A\!\bigl(\alpha^* \cdot \beta\bigr) \mathrm{vol},
$$

where $\int_A \colon A \to \emptystrand$ is the Frobenius form, $\alpha^* = S(\alpha)$ is the antipode-conjugate, and $\mathrm{vol} \in \Omega^n(A)$ is the volume form (the unique invariant top form normalised by $\int_A(\mathrm{vol}) = 1$). Its square is computed in [the square of the Hodge star](#prop:quantum-hodge-square); classically it is $(-1)^{k(n-k)}$.
