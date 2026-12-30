Let $R$ be an integral domain and $A$ a coalgebra over $R$, for example the coordinate algebra of $\mathrm{SU}_q(2)$. Let $u = (u_{mk})$ be an $n \times n$ array of linearly independent elements of $A$ with $\Delta u_{mk} = \sum_l u_{ml} \otimes u_{lk}$, for example the matrix coefficients $D^j_{mk}$ of the simple object of spin $j$, where $n = 2j+1$.

Let $\Omega$ be a free left $A$-module with a finite basis $\omega_1, \dots, \omega_r$ of left-invariant forms, as in a left-covariant differential calculus \cite{woronowicz1989}. An $R$-linear operator $T$ on $\Omega$ has components $T_{ij} \colon A \to A$ with $T\bigl(\sum_j f_j \omega_j\bigr) = \sum_{i,j} T_{ij}(f_j)\,\omega_i$. It is *left covariant* if $\Delta \circ T_{ij} = (\mathrm{id} \otimes T_{ij}) \circ \Delta$ for all $i, j$. Let $\Omega_u \subset \Omega$ be the span of the forms $u_{mk}\,\omega_i$.

1. *A left-covariant operator acts on the second index only:*
$$
  T_{ij}(u_{mk}) = \sum_l \varepsilon\bigl(T_{ij}(u_{lk})\bigr)\, u_{ml}.
$$
In particular $T$ maps $\Omega_u$ to itself.

2. *If $T$ has a nonzero eigenform in $\Omega_u$ with eigenvalue $\mu$, then it has $n$ linearly independent eigenforms in $\Omega$ with eigenvalue $\mu$.*

**The $q$-Laplacian.** Let $q > 1$ and let $A$ be the coordinate algebra of $\mathrm{SU}_q(2)$ over $\mathbb{R}$. Suppose that the [$q$-Laplacian](#meqou-foundations:rem:q-laplacian-interpretation) $\Delta_q$ is left covariant on $\Omega = \Omega^1(A)$ and symmetric for an inner product, such as the [Tanaka--Webster inner product](#meqou-foundations:rem:hodge-laplacian-relation). For every spin $j$ the finite-dimensional space $\Omega_u$ is then invariant, so it contains an eigenform, and $\Delta_q$ has an eigenvalue of multiplicity at least $2j + 1$. The multiplicities are therefore unbounded.

In the [$q$-Fourier model](#def:q-fourier-model) [every eigenvalue has multiplicity at most two](#prop:q-fourier-model-spectral-sobolev). So this $\Delta_q$ is not unitarily equivalent to the model. The compact resolvent and the Sobolev constant $C_q$ of the model are statements about functions on a circle, and they do not transfer to $\Omega^1(A)$ in this way.
