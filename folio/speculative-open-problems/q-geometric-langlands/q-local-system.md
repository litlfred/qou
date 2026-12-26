Let $q \in \mathbb{C}^\times$ with $|q| \neq 1$ ([aether deformation parameter](#quantum-observable-universe:def:aether-parameter)). Let $\mathcal{O}$ be the ring of holomorphic functions on $\mathbb{C}^\times$, and let $\sigma_q$ be the ring automorphism $(\sigma_q f)(z) = f(qz)$, applied entrywise to vectors and matrices.

A **:defterm[$q$-local system]{#q-local-system}** of rank $n$ on $\mathbb{C}^\times$ is a matrix $A \in \mathrm{GL}_n(\mathcal{O})$. It is read as the $q$-difference equation

$$
  s(qz) = A(z)\, s(z), \qquad s \colon \mathbb{C}^\times \to \mathbb{C}^n .
$$

A **gauge transformation** is a matrix $g \in \mathrm{GL}_n(\mathcal{O})$. It acts on $q$-local systems by

$$
  g \cdot A = \sigma_q(g)\, A\, g^{-1}.
$$

This is an action of the group $\mathrm{GL}_n(\mathcal{O})$: $1 \cdot A = A$ and $(gh) \cdot A = g \cdot (h \cdot A)$. If $s$ solves the equation for $A$, then $gs$ solves the equation for $g \cdot A$. Two $q$-local systems are **equivalent** if they lie in the same orbit.

For a connected complex reductive group $G$, a $G$-valued $q$-local system is defined in the same way, with $G(\mathcal{O})$ in place of $\mathrm{GL}_n(\mathcal{O})$. The aether deformation parameter enters the chapter only as this difference parameter. The level $\kappa$ of the quantum-group form of geometric Langlands is a separate parameter and is not identified with $q$.
