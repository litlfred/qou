One constructs the [direct limit algebra](#def:direct-limit-algebra) $\mathcal{A}_\infty$ for $G = \mathrm{SU}(2)$ from the [brane tower for SU(2)](#ex:recursive-brane-tower-su2).

**The tower of endomorphism algebras.** The levels are $A_n = \mathcal{O}(T^n\,\mathrm{SU}(2))$. The embeddings $\ell_{n+1}$ and augmentations $r_{n+1}$ induce the transition maps
$$
  \mathrm{End}_{\mathbf{C}}(A_n) \longrightarrow \mathrm{End}_{\mathbf{C}}(A_{n+1}),
  \qquad
  \psi \longmapsto \ell_{n+1} \circ \psi \circ r_{n+1} .
$$
They are injective and multiplicative, and they send the identity to the idempotent $e_{n+1} = \ell_{n+1} r_{n+1}$ rather than to the identity. Every algebra in the tower is infinite-dimensional, because already $A_0$ is.

**The direct limit.** The direct limit algebra is
$$
  \mathcal{A}_\infty = \varinjlim_n \mathrm{End}_{\mathbf{C}}(A_n) ,
$$
taken in non-unital algebras, since the transition maps are not unital; $\mathcal{A}_\infty$ has no unit.
An element of $\mathcal{A}_\infty$ is represented by an endomorphism of some level $A_n$. Two representatives agree when their images agree at a common higher level. The limit is infinite-dimensional, and each $\mathrm{End}_{\mathbf{C}}(A_n)$ embeds in it as a subalgebra, not as a unital one.

**What it is not.** The limit is not the enveloping algebra $U(\mathfrak{su}(2))$, and it is not the algebra of left-invariant differential operators on $\mathrm{SU}(2)$: both of those are unital and of countable dimension, while $\mathcal{A}_\infty$ has no unit and already $\mathrm{End}_{\mathbf{C}}(A_0)$ has uncountable dimension. The finite-dimensional data in the tower are the Lie algebras $\mathrm{Lie}(T^n\,\mathrm{SU}(2))$, of dimension $3 \cdot 2^n$. They form a direct system along the zero sections whose union $\mathfrak{su}(2) \ltimes \mathfrak{n}_\infty$, with $\mathfrak{n}_\infty = \mathfrak{su}(2) \otimes \mathfrak{m}_\infty$ the union of the $\mathfrak{n}_n$ along $\mathbb{R}[\varepsilon_1, \dots, \varepsilon_n] \subset \mathbb{R}[\varepsilon_1, \dots, \varepsilon_{n+1}]$, is itself infinite-dimensional ([brane tower for SU(2)](#ex:recursive-brane-tower-su2)).
