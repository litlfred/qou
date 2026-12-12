**Proposition 3.2.1.** Let $\mathfrak{g}$ be a free module over $k$, a commutative ring with unity, and assume that $\mathfrak{g}$ has a skew-symmetric pairing $[\ ,\ ]\colon\mathfrak{g}\otimes\mathfrak{g}\to\mathfrak{g}$. Choose a basis $\mathfrak{g} = k\langle x_\alpha\rangle_{\alpha\in A}$ and suppose that $A$ is finite with at least two elements and is well ordered by $<$. Let $J$ be the two sided-ideal of $T\mathfrak{g}$

$$
J := (xy - yx - [x, y] \mid x, y\in\mathfrak{g})
$$

and impose a graded lexicographic ordering on $T\mathfrak{g}$ via $<$ with $\deg(x_\alpha) = 1$ for $\alpha\in A$. Identifying $\mathfrak{g}$ with its image in $T\mathfrak{g}$, the set

$$
G := \{g_{\alpha,\beta} := x_\alpha x_\beta - x_\beta x_\alpha - [x_\alpha, x_\beta] \mid \alpha, \beta\in A,\ \alpha > \beta\}
$$

is a Gröbner–Shirshov basis for $J$ whenever $[\ ,\ ]$ satisfies the Jacobi identity.

The converse (a Gröbner–Shirshov basis forces the Jacobi identity) and the case of an infinite basis are stated in the source but are not proved here.

> **Erratum E3.5.** The section assumes "$k$ is a field of zero characteristic", while the proposition (and its proof, "if $k$ is not a field") is over a commutative ring with unity. The proposition holds as stated over any commutative ring, so the section's assumption should be read as not applying to it.
