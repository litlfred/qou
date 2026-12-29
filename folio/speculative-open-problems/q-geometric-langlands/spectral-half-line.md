*Let $Z$ be a [local $q$-zeta datum](#quantum-observable-universe:def:local-q-zeta-function) with real $q > 1$ and eight Frobenius eigenvalues $\alpha_1, \ldots, \alpha_8$, satisfying the two Weil inputs of the [Hasse--Weil bound](#quantum-observable-universe:thm:hasse-weil-bound): the functional equation pairs each $\alpha_i$ with $q/\alpha_i$, and the Castelnuovo--Severi inequality gives $|\alpha_i|^2 \le q$. Let $\rho_1, \ldots, \rho_8 \in \mathbb{C}$ be the eigenvalues of eight eigenvectors of a linear operator $\xi_q$, the intended instance being the [Reeb derivation](#quantum-observable-universe:def:categorical-reeb-derivation), and write $\mathrm{Spec}(\xi_q) = \{\rho_1, \ldots, \rho_8\}$. Assume the* **Reeb identification hypothesis**

$$
\alpha_i = q^{\rho_i} \qquad (i = 1, \ldots, 8).
$$

*Then:*

1. *$\mathrm{Re}(\rho_i) = \tfrac{1}{2}$ for every $\rho_i \in \mathrm{Spec}(\xi_q)$;*
2. *$\sum_{i=1}^{8} \mathrm{Re}(\rho_i) = 4 = g$, the genus of Bring's curve; this part uses the functional equation and not the Castelnuovo--Severi inequality.*

The Reeb identification hypothesis is not established for the framework's Reeb derivation: no operator in the corpus is known to satisfy it (bean `qou-rsid`). It is consistent, because a diagonal operator built from any choice of exponents satisfies it. It cannot be satisfied by a periodic operator, one with $\xi_q^{\Omega} = 1$ for some integer $\Omega \ge 1$, when $q$ and one $\alpha_i$ are algebraic numbers, as they are for every curve over a finite field. Periodicity and item 1 force each $\rho_i$ to be a primitive sixth root of unity, which is algebraic and not real, and the Gelfond--Schneider theorem \cite{gelfond1934, schneider1935, waldschmidt2009-auxiliary-functions-transcendence}, which is proved in Lean here (`MathlibExt.GelfondSchneider.transcendental_cpow`), then makes $q^{\rho_i}$ transcendental. So the corollary expresses the finite-field Weil bound in logarithmic spectral coordinates, and it says something about $\xi_q$ only once the identification is supplied. In an explicit-formula expansion with real $X > 0$, each mode then has amplitude $|X^{\rho_i}/[\rho_i]_q| = X^{1/2}/|[\rho_i]_q|$, giving square-root scaling.

Item 2 is weaker than item 1. Real parts $\{0.3, 0.7\}$ satisfy the reflection symmetry behind it and violate the line. But it is weaker in a useful direction. It is a single real number, the real part of the trace of $\xi_q$ on the eight fundamental modes, and it does not depend on the Castelnuovo--Severi inequality. So it is a necessary condition against which a candidate $\xi_q$ can be tested before any of the harder machinery is invoked.
