Let $(\mathbf{C}, A, \tau)$ be the Descartes :refterm[quantum universe]{#meqou-foundations:quantum-universe}, with base :refterm[Bring's surface]{#meqou-foundations:brings-surface} $\mathcal{S}$ of genus $4$ and $\chi(\mathcal{S}) = \chi_{\mathrm{eu}}(M_0) = -6$. Let $\xi$ be its Reeb $\mathrm{U}(1)$-bundle, the unit tangent bundle of $\mathcal{S}$. The Kummer root levels of $\xi$ are the $n \geq 1$ that divide $\chi(\mathcal{S})$:

**Theorem.** For $n \geq 1$, $n$ divides $\chi(\mathcal{S}) = -6$ if and only if $n \in \{1, 2, 3, 6\}$.

**Remark (topology of the Reeb bundle).** The theorem is the arithmetic half of the following facts about $\xi$, whose topological half rests on the first Chern class of a circle bundle over a surface and is a cited input.

1. $e(\xi) = c_1(\xi) = -6 \in H^2(\mathcal{S}, \mathbb{Z}) \cong \mathbb{Z}$. In particular $\xi$ has no section; equivalently, $\mathcal{S}$ carries no nowhere-vanishing vector field.
2. For $n \geq 1$, $\xi$ has an $n$-th root if and only if $n \in \{1, 2, 3, 6\}$. For every other $n$ the obstruction $-6 \bmod n \in H^2(\mathcal{S}, \mu_n) \cong \mathbb{Z}/n$ is non-zero.
3. For any one-dimensional locus $\Sigma \subset \mathcal{S}$, the restriction of each of these classes to $\Sigma$ is zero, since $H^2(\Sigma, \cdot) = 0$.

Item 1: by the [structural properties of a QOU](#meqou-foundations:thm:qu-to-qou), item 2, $e(\xi) = c_1(\xi) = \chi(\mathcal{S}) = -6$ for the unit tangent bundle. A section would trivialise $\xi$ and force $e(\xi) = 0$.

Item 2: by the [structural properties of a QOU](#meqou-foundations:thm:qu-to-qou), item 3, $\xi$ has an $n$-th root if and only if $n \mid \chi(\mathcal{S}) = -6$, with obstruction $-6 \bmod n$; see also the [Kummer specialisation](#conj:ns-kummer-specialisation). The theorem above then lists the levels.

Item 3: $\Sigma$ has dimension $1$, so $H^2(\Sigma, M) = 0$ for every coefficient group $M$ (Godement II.5.12).

*Scope of the curve restriction.* Item 2 holds for the global class on $\mathcal{S}$ ($\kappa_0 \bmod 2\kappa$ for $\kappa \geq 4$), whereas on $\mathcal{S}$ the jet corrections $\delta_n$ lie in the image of $H^2(\mathcal{S}, \mathcal{O}_{\mathcal{S}}) = 0$ and on any one-dimensional locus $\Sigma \subset \mathcal{S}$ the restriction $e(\xi)|_\Sigma$ vanishes identically by item 3. Moreover, the [core-Levi form](#prop:core-levi-form) yields a single Levi scalar $\xi\cdot\mathrm{curl}\,\xi$, and an explicit Beltrami solution refutes the implication from non-degenerate Levi data to finite-time blow-up (branch (A) of the [Levi degeneracy conjecture](#conj:levi-degeneracy)). Conditional blow-up criteria via vorticity lower bounds and [BKM divergence](#conj:q-bkm) require a non-vanishing cohomological obstruction on $\Sigma$, which does not exist when $\dim \Sigma = 1$. Whether the Reeb field vanishes dynamically along $\Sigma$ is a separate PDE question outside the scope of this theorem.
