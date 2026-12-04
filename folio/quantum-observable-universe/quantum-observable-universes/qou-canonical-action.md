Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} equipped with connection $\nabla$, :refterm[aether parameter]{#aether-parameter} $q$, $q$-Hodge star $\star_q$, and state $\psi \colon \mathbf{1} \to A$. Then $(\mathbf{C}, A, \tau)$ determines a :refterm[categorical action]{#categorical-action}, unique up to a scalar $\lambda \in R^{\times}$:

$$
  \mathfrak{S}_q = \mathrm{tr}(\mathcal{L}_q),
$$

where $\mathcal{L}_q = \mathcal{L}_q(\nabla, \psi)$ is the :refterm[categorical Lagrangian]{#categorical-lagrangian}, together with a gravity summand built from the Frobenius form:

$$
  \mathfrak{S}_q = \mathrm{tr}(\mathcal{L}_q) + \mathrm{tr}\bigl(q \cdot R_{\int}\bigr).
$$

The gravity summand is added, not produced: $\mathcal{D}_\nabla$ is built from $\nabla$, $\xi$ and $q$, so no power of it depends on $\int_A$, and $R_{\int}$ cannot arise from $\mathrm{tr}(\mathcal{D}_\nabla^{k})$ for any $k$. By the [powers of the Dirac operator](#prop:dirac-power-expansion), with $X = \nabla$ and $Y = \iota_\xi\nabla$, the categorical trace gives three scalars in $R = \mathrm{End}_{\mathbf{C}}(\mathbf{1})$:

$$
  \mathfrak{S}_q = 
  \underbrace{\int_A \mathrm{tr}_A\bigl(q \cdot R_{\int}\bigr)}_{\text{curvature of } \int_A} + 
  \underbrace{q^{-2}\,\mathrm{tr}(X^2) + 2q^{-1}\hbar_q\,\mathrm{tr}(XY) + \hbar_q^{2}\,\mathrm{tr}(Y^2)}_{\mathrm{tr}(\mathcal{D}_\nabla^{2}),\ \text{linear in the curvature of } \nabla} + 
  \underbrace{\int_A S(\psi)\cdot\mathcal{D}_\nabla\psi}_{\text{coupling of the state } \psi}.
$$

Here $R_{\int} \in \mathrm{End}_{\mathbf{C}}(A)$ is the curvature of the Frobenius form $\int_A \colon A \to \mathbf{1}$, $\hbar_q = 1 - q^{-1}$, and the third term pairs the state $\psi \colon \mathbf{1} \to A$ with $\mathcal{D}_\nabla\psi$ under $\int_A$. Read physically, the first is the gravity term, and its gravity reading is named choice N28 ([named choices](#sec:introduction-named-choices)); the third is the matter term. The second is of Chern--Weil type: $\mathrm{tr}(X^2)$ is a trace of curvature once the representative respects composition, and it is linear in it. A Yang--Mills term quadratic in the curvature, $F_\nabla \wedge_q \star_q F_\nabla$, does not occur in $\mathrm{tr}(\mathcal{D}_\nabla^{2})$; the first such term is $q^{-4}\,\mathrm{tr}(X^4)$ in $\mathrm{tr}(\mathcal{D}_\nabla^{4})$ ([powers of the Dirac operator](#prop:dirac-power-expansion), item 3).

**Where each object lives.** Every symbol in the action is a morphism or an object of the rigid braided monoidal category $\mathbf{C}$, or a scalar in its ground ring.

| Symbol | What it is | Where it lives |
|---|---|---|
| $\mathbf{1}$ | the monoidal unit | an object of $\mathbf{C}$ |
| $R = \mathrm{End}_{\mathbf{C}}(\mathbf{1})$ | the ground ring (commutative) | scalars |
| $A$ | the [Frobenius--Hopf aether](#def:frobenius-hopf-aether): an algebra with product $\mu$, unit $\eta$ and antipode $S$ | an object of $\mathbf{C}$ |
| $q$ | the [aether parameter](#def:aether-parameter) | $R$ |
| $\int_A$ | the Frobenius form | a morphism $A \to \mathbf{1}$ |
| $\psi$ | the state | a morphism $\mathbf{1} \to A$ |
| $S$ | the antipode, so $S(\psi) = S \circ \psi$ | a morphism $A \to A$ |
| $\nabla$ | the connection | a morphism $A \to A \otimes \Omega^1(A)$, read through its representative in $\mathrm{End}_{\mathbf{C}}(A)$ |
| $\xi$ | the [Reeb derivation](#def:categorical-reeb-derivation) $\varphi - \mathrm{id}_A$ | $\mathrm{End}_{\mathbf{C}}(A)$ |
| $\iota_\xi\nabla$ | $\nabla$ contracted with $\xi$ | $\mathrm{End}_{\mathbf{C}}(A)$ |
| $\mathcal{D}_\nabla$ | the [Dirac operator](#def:categorical-dirac-operator) $q^{-1}\nabla + (1-q^{-1})\,\iota_\xi\nabla$ | $\mathrm{End}_{\mathbf{C}}(A)$ |
| $\mathcal{L}_q$ | the [Lagrangian](#def:categorical-lagrangian) $\mathcal{D}_\nabla^2 + \psi^* \otimes \mathcal{D}_\nabla\psi$, with $\psi^* = \int_A \circ \mu \circ (S(\psi) \otimes \mathrm{id}_A) \colon A \to \mathbf{1}$ | $\mathrm{End}_{\mathbf{C}}(A)$ |
| $R_{\int}$ | the Frobenius--Ricci endomorphism, the curvature of $\int_A$ | $\mathrm{End}_{\mathbf{C}}(A)$ |
| $\mathrm{tr}$ | the categorical trace $\mathrm{ev}_A \circ \mathrm{swap} \circ (- \otimes \mathrm{id}_{A^\vee}) \circ \mathrm{coev}_A$ | a map $\mathrm{End}_{\mathbf{C}}(A) \to R$ |
| $\mathfrak{S}_q$ | the action | $R$ |

The categorical trace factors as $\mathrm{tr} = \int_A \circ \mathrm{tr}_A$, so all three summands share the same integration. The action $\mathfrak{S}_q$ is the analogue of Hamilton's classical $S = \int L\,\mathrm{d}t$, with $\int_A$ replacing integration over spacetime and $\mathcal{L}_q$ replacing the Lagrangian density. The single scalar $\lambda$ tracks the normalization of the Frobenius form $\int_A$, corresponding to the freedom in choosing physical units.
