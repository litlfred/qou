Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) whose category $\mathbf{C}$ is preadditive with biadditive $\otimes$, and let $R := \mathrm{End}_{\mathbf{C}}(\emptystrand)$, a commutative ring, with [Grothendieck group](#def:grothendieck-group-of-a-qou) $K_0(\mathbf{C})$ and degree-zero [Hochschild homology](#def:hochschild-homology) $HH_0(\mathbf{C})$, the direct sum of the endomorphism modules of the objects modulo the commutator relations $fg = gf$ \cite{loday-1998}.

The **:defterm[Chern character]{#chern-character}** of $\mathbf{C}$ is the group homomorphism

$$
  \mathrm{ch} \colon K_0(\mathbf{C}) \longrightarrow HH_0(\mathbf{C}), \qquad [X] \longmapsto [\mathrm{id}_X],
$$

sending the isomorphism class of an object to the cocenter class of its identity endomorphism. It is well defined on every additive $R$-linear category because $\mathrm{id}_{X \oplus Y} = \mathrm{id}_X \oplus \mathrm{id}_Y$ decomposes into orthogonal summand projections, giving $[\mathrm{id}_{X \oplus Y}] = [\mathrm{id}_X] + [\mathrm{id}_Y]$ in $HH_0(\mathbf{C})$ \cite{bghl-2017}.

On a rigid monoidal category the categorical dimension factors through $\mathrm{ch}$ ([factorisation and block presentation](#rem:chern-character-dimension-factorisation)).
