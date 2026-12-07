The idea is that a line in a two-dimensional space is the same thing as the orthogonal projector onto it, and that subtracting half the identity turns that projector into a traceless matrix with eigenvalues $\pm\tfrac12$. Lines form $\mathbb{P}(V)$, which the symmetry group sees as $G/T$; traceless matrices with fixed eigenvalues form a single conjugation orbit, a sphere. The shift $\sigma$ matches the two descriptions, and self-adjointness is what makes the matching one-to-one: without it, an oblique idempotent such as $\begin{pmatrix}1&1\\0&0\end{pmatrix}$ has the same image as an orthogonal projector, so idempotents alone overcount the lines.

Throughout, a projector means a self-adjoint idempotent for the positive-definite involutive structure $\dagger$ ([involutive structure](#def:involutive-structure)), and $G$ acts on $\mathrm{End}(V)$ and on $\mathrm{Ad}(A)$ by conjugation. Applying the fibre functor, $V$ becomes a two-dimensional complex vector space with the Hermitian inner product induced by $\dagger$, $G$ acts on it by unitary transformations of determinant one, $G \cong \mathrm{SU}(2)$, and the fibre of $\mathrm{Ad}(A)$ is the space of traceless endomorphisms.

*(1) The involution.* Let $\rho$ be a rank-$1$ projector, $\rho^2 = \rho = \rho^\dagger$ with $\mathrm{tr}(\rho) = 1$. Since $V$ has dimension $2$, $\sigma(\rho) = \rho - \tfrac{1}{2}\mathrm{id}_V$ has trace $1 - \tfrac{1}{2}\cdot 2 = 0$, so $\sigma(\rho) \in \mathrm{Ad}(A)$, and

$$
  \sigma(\rho)^2
  = \rho^2 - \rho + \tfrac{1}{4}\mathrm{id}_V
  = \tfrac{1}{4}\mathrm{id}_V,
$$

so $(2\sigma(\rho))^2 = \mathrm{id}_V$.

*(2) Projectors form $G/T$.* A rank-$1$ projector is the orthogonal projection onto its image, a line $L \subset V$, and every line arises this way; so the rank-$1$ projectors are in bijection with $\mathbb{P}(V)$. The group $G$ acts transitively on lines: given a unit vector $v \in L$, complete it to an orthonormal basis $(v, w)$ and rescale $w$ by a phase so that the matrix $(v\ w)$ has determinant one; this element of $G$ carries the line through the first basis vector to $L$. Fix the projector $\rho_0 = \mathrm{diag}(1, 0)$. An element $g \in G$ fixes $\rho_0$ under conjugation exactly when it preserves its image and kernel, the two coordinate lines, that is, when $g$ is diagonal; the stabiliser is the maximal torus $T$. Hence $\mathbb{P}(V) \cong G/T$ as $G$-spaces.

*(3) The coadjoint orbit.* The map $\sigma$ is the restriction of the affine bijection $X \mapsto X - \tfrac12\mathrm{id}_V$ of $\mathrm{End}(V)$, so it is injective, and it commutes with conjugation by $G$. Its image is therefore the $G$-orbit of $\sigma(\rho_0) = \mathrm{diag}(\tfrac12, -\tfrac12)$ in $\mathrm{Ad}(A)$, which, under the identification of $\mathrm{Ad}(A)$ with its dual by the trace form, is the coadjoint orbit through $\sigma(\rho_0)$. This orbit consists of the traceless self-adjoint $X$ with $X^2 = \tfrac14\mathrm{id}_V$: any such $X$ has eigenvalues $\pm\tfrac12$, so $X + \tfrac12\mathrm{id}_V$ is a rank-$1$ projector. It is the sphere $\{X : \mathrm{tr}(X^2) = \tfrac12\}$ in the three-dimensional real space of traceless self-adjoint endomorphisms, a closed subset. Thus $\sigma$ identifies $\mathbb{P}(V) \cong G/T$ with a closed coadjoint orbit in $\mathrm{Ad}(A)$.

In Lean, `fai_projector_coadjoint_orbit` proves the involution of part (1) for any idempotent, and `fai_projector_coadjoint_orbit_orbit` proves that $\sigma(\rho)$ is unitarily conjugate to $\tfrac12\mathrm{diag}(1,-1)$ for a Hermitian rank-$1$ projector on $\mathbb{C}^2$, which is the orbit statement of part (3). The identification with $G/T$ in part (2) is not formalised. $\square$
