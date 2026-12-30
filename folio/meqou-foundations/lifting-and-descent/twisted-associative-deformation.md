Let $R$ be a commutative ring with an ideal $\mathfrak{a}$, and let $\mathcal{O}$ be a sheaf of commutative $R$-algebras on a topological space $M$.

**Deformations.** An *associative $R$-deformation* of $\mathcal{O}$ is a sheaf $\mathcal{A}$ of $R$-algebras, not necessarily commutative, with a homomorphism $\pi \colon \mathcal{A} \to \mathcal{O}$ of sheaves of $R$-algebras, such that $M$ has an open cover with the following property. For every open set $T$ inside a member of the cover, $\mathcal{A}(T)$ is flat over $R$ and $\mathfrak{a}$-adically complete and separated, and $\pi$ induces an isomorphism $\mathcal{A}(T)/\mathfrak{a}\mathcal{A}(T) \cong \mathcal{O}(T)$. A *gauge equivalence* of two deformations is an isomorphism of sheaves of $R$-algebras that commutes with the maps to $\mathcal{O}$.

**Twisted deformations.** A **:defterm[twisted associative deformation]{#twisted-associative-deformation}** of $\mathcal{O}$ over $R$ consists of

- an open cover $(U_i)$ of $M$ and, for each $i$, a sheaf $\mathcal{A}_i$ of $R$-algebras on $U_i$ with a map $\pi_i$ to $\mathcal{O}$, satisfying the conditions above for every open $T \subseteq U_i$;
- homomorphisms $\psi_{ij} \colon \mathcal{A}_j \to \mathcal{A}_i$ of sheaves of $R$-algebras over $U_i \cap U_j$ that commute with the maps to $\mathcal{O}$;
- sections $g_{ijk}$ of $\mathcal{A}_i$ over $U_i \cap U_j \cap U_k$, invertible and congruent to $1$ modulo $\mathfrak{a}$, with
$$
  \psi_{ij} \circ \psi_{jk} = \mathrm{Ad}(g_{ijk}) \circ \psi_{ik},
  \qquad
  g_{ijk}\, g_{ikl} = \psi_{ij}(g_{jkl})\, g_{ijl}.
$$

It is *untwisted* when every $g_{ijk}$ is $1$; then the $\psi_{ij}$ compose, and the $\mathcal{A}_i$ glue. A deformation $\mathcal{A}$ generates an untwisted one on any cover as in its definition: $\mathcal{A}_i = \mathcal{A}|_{U_i}$, $\psi_{ij} = \mathrm{id}$, $g_{ijk} = 1$.

**Twisted gauge equivalence.** On one cover, a twisted gauge equivalence from $(\mathcal{A}_i, \psi, g)$ to $(\mathcal{A}'_i, \psi', g')$ consists of isomorphisms $\theta_i \colon \mathcal{A}_i \to \mathcal{A}'_i$ over $\mathcal{O}$ and sections $b_{ij} \equiv 1 \pmod{\mathfrak{a}}$ of $\mathcal{A}_i$ over $U_i \cap U_j$ with
$$
  \psi'_{ij} \circ \theta_j = \theta_i \circ \mathrm{Ad}(b_{ij}) \circ \psi_{ij},
  \qquad
  g'_{ijk} = \theta_i\bigl(b_{ij}\, \psi_{ij}(b_{jk})\, g_{ijk}\, b_{ik}^{-1}\bigr).
$$
Two twisted deformations on different covers are *twisted gauge equivalent* when they become so after restriction to some common refinement of the two covers.

These are Yekutieli's notions \cite{yekutieli2015-twisted-dq}, described by an open cover.
