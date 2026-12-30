This remark relates the [Chern character](#def:chern-character) to the categorical dimension.

**The factorisation of the categorical dimension.** Whenever $\mathbf{C}$ is an $R$-linear [rigid monoidal category](#def:rigid-monoidal-category) with a [pivotal structure](#meqou-annexes:rem:glossary-pivotal-category) and $\mathrm{End}_{\mathbf{C}}(\emptystrand) \cong R$, the categorical trace $\mathrm{tr} \colon \mathrm{End}_{\mathbf{C}}(X) \to \mathrm{End}_{\mathbf{C}}(\emptystrand) \cong R$ is cyclic, $\mathrm{tr}(fg) = \mathrm{tr}(gf)$, on all composable morphisms $f \colon X \to Y$ and $g \colon Y \to X$. Cyclicity annihilates all categorical commutators, so $\mathrm{tr}$ descends to an $R$-linear evaluation functional

$$
  \mathrm{ev} \colon HH_0(\mathbf{C}) \longrightarrow R, \qquad \mathrm{ev}[f] = \mathrm{tr}(f),
$$

and the [categorical dimension](#def:categorical-trace) $\operatorname{dim}_{\mathbf{C}}(X) = \mathrm{tr}(\mathrm{id}_X)$ on $K_0(\mathbf{C})$ factors as the composite

$$
  K_0(\mathbf{C}) \xrightarrow{\ \mathrm{ch}\ } HH_0(\mathbf{C}) \xrightarrow{\ \mathrm{ev}\ } R, \qquad \operatorname{dim}_{\mathbf{C}} = \mathrm{ev} \circ \mathrm{ch}.
$$

**The semisimple block presentation.** On any split-semisimple sector with a finite set $\{V_\lambda\}_{\lambda \in \Lambda}$ of simple objects, endomorphisms of each simple object are scalars and there are no nonzero morphisms between different ones. Take the direct sum of the $V_\lambda$, each once, and let $p_\lambda$ be its projection onto $V_\lambda$. These projections are pairwise orthogonal central idempotents of its endomorphism algebra, and $p_\lambda$ splits through a single copy of $V_\lambda$. The classes $[p_\lambda] = [\mathrm{id}_{V_\lambda}]$ therefore form an $R$-basis of the sector's degree-zero Hochschild module $HH_0 \cong R^{\Lambda}$, in which

$$
  \mathrm{ch}\Bigl(\sum_{\lambda \in \Lambda} n_\lambda [V_\lambda]\Bigr) \;=\; \sum_{\lambda \in \Lambda} n_\lambda\, [p_\lambda] \;=\; (n_\lambda)_{\lambda \in \Lambda},
  \qquad
  \mathrm{ev}(\varphi) \;=\; \sum_{\lambda \in \Lambda} \varphi(\lambda)\,\operatorname{dim}_{\mathbf{C}}(V_\lambda).
$$

This factorisation separates two distinct pieces of data: $\mathrm{ch}$ records the integral multiplicity vector $(n_\lambda) \in \mathbb{Z}^{\Lambda}$ of constituents, whereas $\mathrm{ev}$ supplies the trace weights $\operatorname{dim}_{\mathbf{C}}(V_\lambda) \in R$ assigned by the rigid duality and balancing structure. For $\mathrm{Rep}(\mathrm{SU}(2))$, $[V_j] \mapsto [\mathrm{id}_{V_j}]$ records the spin-$j$ multiplicity. With the standard pivotal structure, the canonical map $V \to V^{**}$, the categorical trace is the trace of linear maps, so $\mathrm{ev}[\mathrm{id}_{V_j}] = 2j + 1$ recovers the representation dimension. A second pivotal structure, the canonical map composed with the action of $-1 \in \mathrm{SU}(2)$, gives $(-1)^{2j}(2j+1)$ instead.
