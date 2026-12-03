Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} equipped with connection $\nabla$, :refterm[aether parameter]{#aether-parameter} $q$, $q$-Hodge star $\star_q$, and state $\psi \colon \mathbf{1} \to A$. Then $(\mathbf{C}, A, \tau)$ determines a :refterm[categorical action]{#categorical-action}, unique up to a scalar $\lambda \in R^{\times}$:

$$
  \mathfrak{S}_q = \mathrm{tr}(\mathcal{L}_q),
$$

where $\mathcal{L}_q = \mathcal{L}_q(\nabla, \psi)$ is the :refterm[categorical Lagrangian]{#categorical-lagrangian}. The square of the Dirac operator decomposes as:

$$
  \mathcal{D}_\nabla^{2} = q \cdot R_{\int} + \mathrm{tr}_A\!\bigl(F_\nabla \wedge_q \star_q F_\nabla\bigr).
$$

Applying the categorical trace term by term gives three scalars in $R = \mathrm{End}_{\mathbf{C}}(\mathbf{1})$:

$$
  \mathfrak{S}_q = 
  \underbrace{\int_A \mathrm{tr}_A\bigl(q \cdot R_{\int}\bigr)}_{\text{curvature of } \int_A} + 
  \underbrace{\int_A \mathrm{tr}_A\bigl(F_\nabla \wedge_q \star_q F_\nabla\bigr)}_{\text{curvature of } \nabla} + 
  \underbrace{\int_A\!\bigl(\psi^* \cdot \mathcal{D}_\nabla\psi\bigr)}_{\text{coupling of the state } \psi}.
$$

Here $R_{\int} \in \mathrm{End}_{\mathbf{C}}(A)$ is the curvature of the Frobenius form $\int_A \colon A \to \mathbf{1}$, $F_\nabla = \nabla \circ \nabla \colon A \to A \otimes \Omega^2(A)$ is the curvature of the connection, and the third term pairs the state $\psi \colon \mathbf{1} \to A$ with $\mathcal{D}_\nabla\psi$ under $\int_A$. Read physically, they are the gravity, Yang--Mills and matter terms; the gravity reading is named choice N28 ([named choices](#sec:introduction-named-choices)).

The categorical trace factors as $\mathrm{tr} = \int_A \circ \mathrm{tr}_A$, so all three summands share the same integration. The second term is the Yang--Mills curvature integral once $\wedge_q$ is defined. The action $\mathfrak{S}_q$ is the analogue of Hamilton's classical $S = \int L\,\mathrm{d}t$, with $\int_A$ replacing integration over spacetime and $\mathcal{L}_q$ replacing the Lagrangian density. The single scalar $\lambda$ tracks the normalization of the Frobenius form $\int_A$, corresponding to the freedom in choosing physical units.
