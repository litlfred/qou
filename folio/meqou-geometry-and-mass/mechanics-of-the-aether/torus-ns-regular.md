Let $(\mathbf{C}, A)$ be a :refterm[quantum universe]{#meqou-foundations:quantum-universe} whose spectral surface is the two-torus $\Sigma_1$ of genus $g = 1$. Its Euler characteristic is

$$
  \chi(A) = 2 - 2g = 0.
$$

**The global :refterm[NS obstruction]{#ns-obstruction} vanishes.**
Under the global surface definition ([NS-regular QOU](#def:ns-regular-qou)), the NS obstruction is the global Euler class of the :refterm[Reeb bundle]{#meqou-foundations:reeb-bundle} $\xi$ on $\mathcal{S} = \Sigma_1$, whose degree is $\deg e(\xi) = \mathrm{tr}(\kappa_0) = \chi(A) = 0$. Hence the global class vanishes in $H^2(\Sigma_1, \mathbb{Z}) \cong \mathbb{Z}$:

$$
  \mathrm{NS}(A) = e(\xi) = 0 \in H^2(\Sigma_1, \mathbb{Z}),
$$

and for every integer $n \geq 1$ its Kummer reduction $\chi(A) \bmod n \in H^2(\Sigma_1, \mu_n)$ vanishes identically ([Kummer specialisation](#conj:ns-kummer-specialisation)). Restricting $\kappa_0$ to a one-dimensional collision locus $\Sigma$ would give $0$ vacuously on every curve because $H^2(\Sigma, \cdot) = 0$; defined on the global surface $\mathcal{S}$, $\mathrm{NS}(A) = 0$ on $\Sigma_1$ contrasts non-degenerately with $\mathrm{NS}(A) = -6 \neq 0$ on :refterm[Bring's surface]{#meqou-foundations:brings-surface} $\Sigma_4$.

The torus quantum universe is therefore categorically **NS-regular**.

**Physical meaning and 2D vs 3D Navier--Stokes scope.**
Because $e(\xi) = 0$, the unit tangent bundle of $\Sigma_1$ is trivial and admits a nowhere-vanishing section. For a 2D incompressible fluid directly on the surface $\Sigma_1 = \mathbb{T}^2$, global regularity for all smooth initial data is a classical PDE theorem (Ladyzhenskaya), owing to 2D vorticity conservation rather than to a vanishing cohomology class. By contrast, the categorical label $\mathrm{NS}(A) = 0$ does not establish global regularity for classical unforced 3D Navier--Stokes (such as Fefferman's Alternative B on $\mathbb{T}^3$): by Tao's averaged Navier--Stokes barrier (*J. Amer. Math. Soc.* **29** (2016), 601--674), no argument that depends only on topology and ignores the structure of the 3D advection nonlinearity $B(u, u) = P[(u \cdot \nabla)u]$ can prove 3D global regularity, and the $q \to 1$ limit at $\nu_q = (q - 1)/(2q)$ is the inviscid Euler limit unless taken along the fixed-$\hbar_q$ scaling branch. Nor does torus regularity arise from core flattening via Levi-eigenvalue degeneration: on the three-dimensional flow domain the Levi datum of the vorticity plane field reduces to a single scalar rather than an eigenvalue pair ([core Levi form](#prop:core-levi-form)).

**Failure of the torus to support the observed physics.**
Because $\Sigma_1$ has genus $g = 1$, the Seifert-genus bound $g(K) \leq g(\Sigma_1)$ admits only genus-$1$ prime torus knots (such as the trefoil $T_{2,3}$), excluding the higher-genus carriers $T_{2,5}$ and $T_{2,7}$. Since $\pi_1(\Sigma_1) = \mathbb{Z}^2$ is abelian, every $\mathrm{SU}(2)$ representation factors through a $\mathrm{U}(1)$ subgroup, reducing the holonomy group to an abelian torus.

**The torus also fails observability.**
Over $\Sigma_1$, flat $\mathrm{SU}(2)$ connections have holonomy contained in $\mathrm{U}(1) \subset \mathrm{SU}(2)$ and are therefore **reducible**: $H^0(\Sigma_1, \mathrm{Ad}(P)) \neq 0$, since the Cartan subalgebra $\mathfrak{u}(1) \subset \mathfrak{su}(2)$ supplies a nonzero parallel section. Consequently $\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) \neq 0$, so the observability axiom fails and the torus is a quantum pre-universe (QPU) rather than a QOU.

**Contrast with the Descartes universe.**

See [Table](#tbl:torus-ns-regular-table-data).

The two-torus is the simplest spectral surface with $\chi(\mathcal{S}) = 0$ and categorical NS-regularity ($\mathrm{NS}(A) = e(\xi) = 0$). Its abelian fundamental group prevents it from supporting an irreducible QOU.

**Other $\chi = 0$ examples (2D spectral surfaces vs 3-manifolds).**
Any genus-1 spectral surface $\mathcal{S}$ has $\chi(\mathcal{S}) = 0$ (such as the flat 2-torus $\mathbb{R}^2/\mathbb{Z}^2$ or a complex elliptic curve) and is categorically NS-regular in the same sense. *Scope note on 3-manifolds:* closed orientable 3-manifolds $M^3$ — such as $\mathbb{T}^3$, the Heisenberg nilmanifold $\mathrm{Heis}(\mathbb{Z}) \backslash \mathrm{Heis}(\mathbb{R})$, Seifert 3-manifolds, and the unit tangent bundle $\mathrm{UT}(\Sigma_4)$ of Bring's surface — satisfy $\chi(M^3) = 0$ automatically by Poincaré duality, whereas $\mathrm{NS}(A) = e(\xi) \in H^2(\mathcal{S}, \mathbb{Z})$ is defined on the 2D spectral surface $\mathcal{S}$ and does not settle 3D Navier--Stokes regularity on $M^3$.
