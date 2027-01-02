The group $K_0(\mathbf{C})$ is the *split* :refterm[Grothendieck group]{#grothendieck-group}, the invariant attached to an additive category without imposing an exact structure; on any semisimple sector every short exact sequence splits and the split and exact Grothendieck groups coincide.

**Trace and categorical dimension.** Whenever $\mathbf{C}$ is a [rigid monoidal category](#def:rigid-monoidal-category) whose unit endomorphisms identify with $R$, every object $X$ is dualizable and carries its [categorical dimension](#def:categorical-trace) $\operatorname{dim}_{\mathbf{C}}(X) = \mathrm{tr}(\mathrm{id}_X) \in \mathrm{End}_{\mathbf{C}}(\emptystrand) \cong R$. Because the categorical trace of a direct sum is the sum of the traces on its summands, $\operatorname{dim}_{\mathbf{C}}(X \oplus Y) = \operatorname{dim}_{\mathbf{C}}(X) + \operatorname{dim}_{\mathbf{C}}(Y)$, the assignment $X \mapsto \operatorname{dim}_{\mathbf{C}}(X)$ descends to a group homomorphism

$$
  \operatorname{dim}_{\mathbf{C}} \colon K_0(\mathbf{C}) \longrightarrow R, \qquad [X] \longmapsto \mathrm{tr}(\mathrm{id}_X),
$$

with no semisimplicity assumption required.

**The semisimple block presentation.** On any finite split-semisimple sector indexed by a finite set $\Lambda$ of [simple objects](#rem:simple-objects-V) $\{V_\lambda\}_{\lambda \in \Lambda}$, every object in the sector decomposes uniquely up to isomorphism as a finite direct sum of the $V_\lambda$, giving a free abelian presentation

$$
  K_0 \;=\; \bigoplus_{\lambda \in \Lambda} \mathbb{Z}\,[V_\lambda] \;\cong\; \mathbb{Z}^{\Lambda}.
$$

In this basis the *rank* homomorphism $K_0 \to \mathbb{Z}$ sends each $[V_\lambda]$ to $1$, counting simple constituents with multiplicity, and the categorical dimension acts by $\sum_{\lambda \in \Lambda} n_\lambda [V_\lambda] \mapsto \sum_{\lambda \in \Lambda} n_\lambda \operatorname{dim}_{\mathbf{C}}(V_\lambda)$.

**The ring structure.** Because $\otimes$ distributes over $\oplus$ in an $R$-linear :refterm[monoidal category]{#meqou-annexes:monoidal-category}, the tensor product descends to $K_0(\mathbf{C})$ via $[X]\cdot[Y] = [X \otimes Y]$; when $\mathbf{C}$ is braided this multiplication is commutative with unit $[\emptystrand]$, forming the *fusion ring* of $\mathbf{C}$. In a ribbon category, $\operatorname{dim}_{\mathbf{C}}(X \otimes Y) = \operatorname{dim}_{\mathbf{C}}(X)\operatorname{dim}_{\mathbf{C}}(Y)$ \cite[§XIV.4]{kassel1995} (Lean `MathlibExt.RibbonTrace.dimR_tensor`), so $\operatorname{dim}_{\mathbf{C}} \colon K_0(\mathbf{C}) \to R$ is a ring homomorphism.
