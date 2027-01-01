Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with monoidal unit $\emptystrand$ and transcription functor $\tau \colon \mathbf{C} \to R\text{-}\mathbf{Mod}$. For any object $E \in \mathrm{Ob}(\mathbf{C})$, its **categorical invariant Hom-group** is the morphism set

$$
  E(\emptystrand) := \mathrm{Hom}_{\mathbf{C}}(\emptystrand, E).
$$

Under Tannaka--Krein reconstruction $\mathbf{C} \simeq \mathrm{Rep}(G)$ along $\tau$, $E(\emptystrand)$ identifies with the $G$-invariant subspace $\tau(E)^G$, measuring the multiplicity of the trivial representation in $\tau(E)$ \cite{tate1974}. In particular, on the adjoint object $\mathrm{Ad}(A)$ the observability axiom $\mathrm{Hom}_{\mathbf{C}}(\emptystrand, \mathrm{Ad}(A)) = 0$ makes $\mathrm{Ad}(A)(\emptystrand)$ a subsingleton (rank $0$).

**Scope.** This invariant Hom-group is a representation-theoretic construction in $\mathbf{C}$, not the arithmetic Mordell--Weil group $E(\mathbb{Q})$ of rational points on an elliptic curve.

Associated to a finite set $S$ of places $\mathfrak{m}$ with local Frobenius data $\alpha_E(\mathfrak{m})$ and norms $N(\mathfrak{m})$ from the [local $q$-zeta function](#def:local-q-zeta-function), the **:defterm[finite-place Euler product]{#categorical-mordell-weil}** is

$$
  L_S(E, t) := \prod_{\mathfrak{m} \in S} \frac{1}{1 - \alpha_E(\mathfrak{m}) t_{\mathfrak{m}} + N(\mathfrak{m}) t_{\mathfrak{m}}^2}.
$$

For a family of localisation homomorphisms $\mathrm{loc}_\rho \colon H^1_\otimes(\mathbf{C}, E) \to H^1_\otimes(\mathbf{C}_\rho, E)$ on first monoidal cohomology, the **monoidal localisation kernel** is the subgroup intersection

$$
  \mathrm{Sha}_q(E) := \ker\!\left(H^1_\otimes(\mathbf{C}, E) \longrightarrow \prod_\rho H^1_\otimes(\mathbf{C}_\rho, E)\right) = \bigcap_\rho \ker(\mathrm{loc}_\rho).
$$
