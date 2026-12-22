Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) whose category $\mathbf{C}$ is preadditive with biadditive $\otimes$, and let $R := \mathrm{End}_{\mathbf{C}}(\mathbf{1})$, a commutative ring, with [Grothendieck group](#def:grothendieck-group-of-a-qou) $K_0(\mathbf{C})$ and degree-zero [Hochschild homology](#def:hochschild-homology) $HH_0(\mathbf{C})$, the direct sum of the endomorphism modules of the objects modulo the commutator relations $fg = gf$ \cite{loday-1998}.

The **:defterm[Chern character]{#chern-character}** of $\mathbf{C}$ is the group homomorphism

$$
  \mathrm{ch} \colon K_0(\mathbf{C}) \longrightarrow HH_0(\mathbf{C}), \qquad [X] \longmapsto [\mathrm{id}_X],
$$

sending the isomorphism class of an object to the cocenter class of its identity endomorphism. It is well defined on every additive $R$-linear category because $\mathrm{id}_{X \oplus Y} = \mathrm{id}_X \oplus \mathrm{id}_Y$ decomposes into orthogonal summand projections, giving $[\mathrm{id}_{X \oplus Y}] = [\mathrm{id}_X] + [\mathrm{id}_Y]$ in $HH_0(\mathbf{C})$ \cite{bghl-2017}.

**The factorisation of the categorical dimension.** Whenever $\mathbf{C}$ is a [rigid monoidal category](#def:rigid-monoidal-category) with $\mathrm{End}_{\mathbf{C}}(\mathbf{1}) \cong R$, the categorical trace $\mathrm{tr} \colon \mathrm{End}_{\mathbf{C}}(X) \to \mathrm{End}_{\mathbf{C}}(\mathbf{1}) \cong R$ is cyclic, $\mathrm{tr}(fg) = \mathrm{tr}(gf)$, on all composable morphisms $f \colon X \to Y$ and $g \colon Y \to X$. Cyclicity annihilates all categorical commutators, so $\mathrm{tr}$ descends to an $R$-linear evaluation functional

$$
  \mathrm{ev} \colon HH_0(\mathbf{C}) \longrightarrow R, \qquad \mathrm{ev}[f] = \mathrm{tr}(f),
$$

and the [categorical dimension](#def:categorical-trace) $\operatorname{dim}_{\mathbf{C}}(X) = \mathrm{tr}(\mathrm{id}_X)$ on $K_0(\mathbf{C})$ factors as the composite

$$
  K_0(\mathbf{C}) \xrightarrow{\ \mathrm{ch}\ } HH_0(\mathbf{C}) \xrightarrow{\ \mathrm{ev}\ } R, \qquad \operatorname{dim}_{\mathbf{C}} = \mathrm{ev} \circ \mathrm{ch}.
$$

**The semisimple block presentation.** On any finite split-semisimple sector indexed by a finite block set $\Lambda$ with pairwise orthogonal central idempotents $\{p_\lambda\}_{\lambda \in \Lambda}$ and simple objects $\{V_\lambda\}_{\lambda \in \Lambda}$, endomorphisms of each simple object are scalars and morphisms between distinct blocks vanish in the cocenter. The classes $[p_\lambda] = [\mathrm{id}_{V_\lambda}]$ therefore form an $R$-basis of the sector's degree-zero Hochschild module $HH_0 \cong R^{\Lambda}$, in which

$$
  \mathrm{ch}\Bigl(\sum_{\lambda \in \Lambda} n_\lambda [V_\lambda]\Bigr) \;=\; \sum_{\lambda \in \Lambda} n_\lambda\, [p_\lambda] \;=\; (n_\lambda)_{\lambda \in \Lambda},
  \qquad
  \mathrm{ev}(\varphi) \;=\; \sum_{\lambda \in \Lambda} \varphi(\lambda)\,\operatorname{dim}_{\mathbf{C}}(V_\lambda).
$$

This factorisation separates two distinct pieces of data: $\mathrm{ch}$ records the integral multiplicity vector $(n_\lambda) \in \mathbb{Z}^{\Lambda}$ of constituents, whereas $\mathrm{ev}$ supplies the trace weights $\operatorname{dim}_{\mathbf{C}}(V_\lambda) \in R$ assigned by the rigid duality and balancing structure. For $\mathrm{Rep}(\mathrm{SU}(2))$, $[V_j] \mapsto [\mathrm{id}_{V_j}]$ records the spin-$j$ multiplicity while $\mathrm{ev}[\mathrm{id}_{V_j}] = 2j + 1$ recovers the representation dimension.
