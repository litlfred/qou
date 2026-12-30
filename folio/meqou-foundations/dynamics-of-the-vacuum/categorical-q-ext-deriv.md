Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) whose category $\mathbf{C}$ is preadditive with biadditive $\otimes$, with [aether deformation parameter](#def:aether-parameter) $q$, and let $(\varTheta_A, \iota_\xi)$ be a *contact pair* on the forms $\Omega^\bullet(A)$: a $1$-form $\varTheta_A$ and a graded derivation $\iota_\xi$ of degree $-1$ with $\iota_\xi^2 = 0$ and $\iota_\xi\varTheta_A = 1$, written $\varTheta_A(\xi) = 1$. The **:defterm[$q$-deformed exterior derivative]{#categorical-q-ext-deriv}** $d_q \colon \Omega^k(A) \to \Omega^{k+1}(A)$ is

$$
  d_q =  q^{-1}d + (1 - q^{-1})\pi_V \circ d,
$$

where $d \colon \Omega^k(A) \to \Omega^{k+1}(A)$ is the differential of the non-commutative de Rham complex and $\pi_V = \varTheta_A \wedge \iota_\xi$ is the contact projection of the pair, an idempotent by the [existence statement](#prop:categorical-q-ext-deriv-exists). When $\mathbf{C}$ carries a [positive-definite dagger](#prop:positive-definite-dagger), the *$q$-adjoint* $\delta_q \colon \Omega^{k+1}(A) \to \Omega^k(A)$ is the formal adjoint of $d_q$ with respect to it. After transcription, $\iota_\xi$ is the contraction with the [categorical Reeb derivation](#def:categorical-reeb) $\xi$; the definition does not use it.
