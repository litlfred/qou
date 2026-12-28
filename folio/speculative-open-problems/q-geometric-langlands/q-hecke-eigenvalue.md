Let $R$ be a commutative ring and $\mathcal{D}$ an $R$-linear category with finite direct sums. Let $M$ be an object whose endomorphisms are exactly the scalars: $r \mapsto r \cdot \mathrm{id}_M$ is a bijection $R \to \mathrm{End}(M)$. Let $j \mapsto N_j$ be a functor from a category $J$ to $\mathcal{D}$. An *eigenvalue* for $(N, M)$ consists of a free module $V_j = R^{n_j}$ for each object $j$ of $J$, a matrix $A(f) \colon V_i \to V_j$ for each morphism $f \colon i \to j$, and isomorphisms

$$
  e_j \colon N_j \simeq M^{n_j} = M \otimes V_j
$$

that carry $N(f)$ to $\mathrm{id}_M \otimes A(f)$.

Then the eigenvalue is unique: for two eigenvalues $(V, A, e)$ and $(V', A', e')$ there are invertible matrices $U_j \colon V_j \to V'_j$ with $U_j\, A(f) = A'(f)\, U_i$ for every $f \colon i \to j$.

**Application.** Let $\mathcal{M}$ be a [$q$-Hecke eigensheaf](#def:q-hecke-eigensheaf) with $\mathrm{End}(\mathcal{M}) = \mathbb{C}$. For a point $x$ take for $J$ the representations of $\check{G}_q$ and for $N_\lambda$ the sheaf $\mathbf{T}_{x,\lambda}^{(q)}(\mathcal{M})$. Then the fibres $V_\lambda^{(q)}(\mathcal{L}_q)_x$, as a functor of the representation, are determined by $\mathcal{M}$ up to isomorphism, namely $V_\lambda^{(q)}(\mathcal{L}_q)_x \simeq \mathrm{Hom}(\mathcal{M}, \mathbf{T}_{x,\lambda}^{(q)}(\mathcal{M}))$. This concerns the fibres at one point. How they vary with $x$ is part of the local system and is not covered.

**Remark.** Residues at singular points do not determine a local system. On a curve of genus $g \geq 1$ without singular points there are no residues, and the classical local systems of rank one are the homomorphisms $\pi_1(X) \to \mathbb{C}^\times$, a group $(\mathbb{C}^\times)^{2g}$.
