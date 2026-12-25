One verifies the [descent lemma](#lem:descent) at the first level for the [brane tower for SU(2)](#ex:recursive-brane-tower-su2).

**The descent map.** The descent $\mathfrak{d}_1 \colon \mathrm{End}_{\mathbf{C}}(A_1) \to \mathrm{End}_{\mathbf{C}}(A_0)$ is the compression $\mathfrak{d}_1(\varphi) = r_1 \circ \varphi \circ \ell_1$. Here $A_0 = \mathcal{O}(\mathrm{SU}(2))$, $A_1 = \mathcal{O}(T\,\mathrm{SU}(2)) = A_0[\omega_1, \omega_2, \omega_3]$, $\ell_1$ includes the polynomials of degree $0$, and $r_1$ sets every $\omega_a$ to $0$ ([jet prolongation for SU(2)](#ex:jet-prolongation-su2)).

**No finite dimension.** Both $\mathrm{End}_{\mathbf{C}}(A_1)$ and $\mathrm{End}_{\mathbf{C}}(A_0)$ are infinite-dimensional, because $A_0$ is. The finite count $6 = 3 + 3$ is the dimension of $\mathrm{Lie}(T\,\mathrm{SU}(2)) = \mathfrak{su}(2) \ltimes \mathfrak{su}(2)_{\mathrm{ab}}$, and on its left-invariant vector fields descent is the Lie algebra map onto $\mathfrak{su}(2)$ ([descent projection for SU(2)](#ex:descent-involution-su2)).

**Surjectivity.** Every $\psi \in \mathrm{End}_{\mathbf{C}}(A_0)$ lifts to $\tilde{\psi} = \ell_1 \circ \psi \circ r_1$, and $\mathfrak{d}_1(\tilde{\psi}) = r_1 \ell_1 \psi r_1 \ell_1 = \psi$. So $\mathfrak{d}_1$ is surjective. The lift commutes with $e_1 = \ell_1 r_1$, so it lies in the block-diagonal subalgebra, on which $\mathfrak{d}_1$ is multiplicative.

**Equivariance.** Left translation by $g \in \mathrm{SU}(2)$ on $T\,\mathrm{SU}(2)$ commutes with the projection $\pi$ and with the zero section, so $r_1$ and $\ell_1$ are $\mathrm{SU}(2)$-equivariant. Hence
$$
  \mathfrak{d}_1(g \cdot \varphi \cdot g^{-1}) = g \cdot \mathfrak{d}_1(\varphi) \cdot g^{-1}, \qquad g \in \mathrm{SU}(2).
$$
