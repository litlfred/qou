Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} whose Hopf--Haar object $A$ has a dual, equipped with connection $\nabla$, :refterm[aether deformation parameter]{#aether-parameter} $q$, $q$-Hodge star $\star_q$, and state $\psi \colon \emptystrand \to A$. Then $(\mathbf{C}, A, \tau)$ determines a :refterm[categorical action]{#categorical-action}:

$$
  \mathfrak{S}_q = \mathrm{tr}(\mathcal{L}_q),
$$

where $\mathcal{L}_q = \mathcal{L}_q(\nabla, \psi)$ is the :refterm[categorical Lagrangian]{#categorical-lagrangian}, together with a gravity summand built from the Frobenius form:

$$
  \mathfrak{S}_q = \mathrm{tr}(\mathcal{L}_q) + \mathrm{tr}\bigl(q \cdot R_{\int}\bigr).
$$

The gravity summand is added, not produced: $\mathcal{D}_\nabla$ is built from $\nabla$, $\xi$ and $q$, so no power of it depends on $\int_A$, and $R_{\int}$ cannot arise from $\mathrm{tr}(\mathcal{D}_\nabla^{k})$ for any $k$. By the [powers of the Dirac operator](#prop:dirac-power-expansion), with $X = \nabla$ and $Y = \iota_\xi\nabla$, the categorical trace gives three scalars in $R = \mathrm{End}_{\mathbf{C}}(\emptystrand)$:

$$
  \mathfrak{S}_q = 
  \underbrace{q\,\mathrm{tr}\bigl(R_{\int}\bigr)}_{\text{curvature of } \int_A} + 
  \underbrace{q^{-2}\,\mathrm{tr}(X^2) + 2q^{-1}\hbar_q\,\mathrm{tr}(XY) + \hbar_q^{2}\,\mathrm{tr}(Y^2)}_{\mathrm{tr}(\mathcal{D}_\nabla^{2}),\ \text{linear in the curvature of } \nabla} + 
  \underbrace{\int_A S(\psi)\cdot\mathcal{D}_\nabla\psi}_{\text{coupling of the state } \psi}.
$$

Here $R_{\int} \in \mathrm{End}_{\mathbf{C}}(A)$ is the curvature of the Frobenius form $\int_A \colon A \to \emptystrand$, $\hbar_q = 1 - q^{-1}$, and the third term pairs the state $\psi \colon \emptystrand \to A$ with $\mathcal{D}_\nabla\psi$ under $\int_A$. Read physically, the first is the gravity term, and its gravity reading is named choice N28 ([named choices](#sec:introduction-named-choices)); the third is the matter term. The second is of Chern--Weil type: $\mathrm{tr}(X^2)$ is a trace of curvature once the representative respects composition, and it is linear in it. A Yang--Mills term quadratic in the curvature, $F_\nabla \wedge_q \star_q F_\nabla$, does not occur in $\mathrm{tr}(\mathcal{D}_\nabla^{2})$; the first such term is $q^{-4}\,\mathrm{tr}(X^4)$ in $\mathrm{tr}(\mathcal{D}_\nabla^{4})$ ([powers of the Dirac operator](#prop:dirac-power-expansion), item 3).

Everything here lives in the braided monoidal category $\mathbf{C}$. The algebra $A$ is an object of $\mathbf{C}$, and the three terms are scalars in its ground ring $R = \mathrm{End}_{\mathbf{C}}(\emptystrand)$, where the aether deformation parameter $q$ also lies. The Frobenius form $\int_A \colon A \to \emptystrand$ and the state $\psi \colon \emptystrand \to A$ are morphisms. The antipode $S$, the Reeb derivation $\xi$, and $\mathcal{D}_\nabla$, $\mathcal{L}_q$ and $R_{\int}$ are endomorphisms of $A$; $R_{\int}$ is the Frobenius–Ricci endomorphism, the curvature of $\int_A$. The connection $\nabla \colon A \to A \otimes \Omega^1(A)$ enters through its representative in $\mathrm{End}_{\mathbf{C}}(A)$. The categorical trace is a map $\mathrm{tr} \colon \mathrm{End}_{\mathbf{C}}(A) \to R$, so $\mathfrak{S}_q \in R$.

The categorical trace $\mathrm{tr}(f) = \widetilde{\mathrm{ev}}_A \circ (f \otimes \mathrm{id}_{A^{\vee}}) \circ \mathrm{coev}_A$ is built from the duality of $A$ alone and does not involve $\int_A$; the Frobenius form enters $\mathfrak{S}_q$ only through $R_{\int}$ and through the adjoint section $\psi^*$ in the state coupling. The action $\mathfrak{S}_q$ is the analogue of Hamilton's classical $S = \int L\,\mathrm{d}t$, with the categorical trace replacing integration over spacetime and $\mathcal{L}_q$ replacing the Lagrangian density. The action is not determined up to a scalar by the data without the scale of $\int_A$: the [next proposition](#prop:qou-canonical-action-scale) says when rescaling the form rescales $\mathfrak{S}_q$.
