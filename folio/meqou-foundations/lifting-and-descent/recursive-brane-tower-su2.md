Continuing the [jet prolongation for SU(2)](#ex:jet-prolongation-su2), one describes the levels of the explicit :refterm[brane]{#meqou-annexes:brane} tower for $G = \mathrm{SU}(2)$.

**Level 0.** $A_0 = \mathcal{O}(\mathrm{SU}(2))$, the coordinate ring over $\mathbb{C}$ of polynomial functions on $\mathrm{SU}(2)$. As an $\mathrm{SU}(2) \times \mathrm{SU}(2)$ representation it decomposes by the Peter–Weyl theorem as $A_0 \cong \bigoplus_{j} V_j \otimes V_j^*$ over $j \in \tfrac12 \mathbb{Z}_{\geq 0}$, where $V_j$ denotes the spin-$j$ representation of dimension $2j + 1$. The isomorphism sends $v \otimes \lambda$ to the matrix coefficient $x \mapsto \lambda(x v)$.

**Level 1.** $A_1 = T(A_0) = \mathrm{Sym}_{A_0}(\Omega^1_{A_0})$. The module $\Omega^1_{A_0}$ is free on the left-invariant forms $\omega_1, \omega_2, \omega_3$, which span over $\mathbb{C}$ a copy of $\mathfrak{su}(2)_{\mathbb{C}}^* \cong V_1$ under right translation. Hence
$$
  A_1 = A_0[\omega_1, \omega_2, \omega_3] \cong \bigoplus_{d \geq 0} A_0 \otimes \mathrm{Sym}^d(V_1) = \mathcal{O}(T\,\mathrm{SU}(2)),
  \qquad
  \mathrm{Sym}^d(V_1) \cong V_d \oplus V_{d-2} \oplus \cdots,
$$
where the last sum ends at $V_0$ or $V_1$. The part of degree at most $1$ is the jet object $J^1(A_0) = A_0 \oplus \Omega^1_{A_0}$, a free $A_0$-module of rank $4$.

**Level 2.** $A_2 = T(A_1) = \mathcal{O}(T^2\,\mathrm{SU}(2))$. The tangent group $T\,\mathrm{SU}(2)$ has dimension $6$, so $\Omega^1_{A_1}$ is free of rank $6$ over $A_1$, and $A_2$ is a polynomial algebra in $6$ variables over $A_1$ and in $3 + 6 = 9$ variables over $A_0$.

**The tower.** Each tangent group is a product of the group with its Lie algebra as a variety, so taking the tangent group doubles the dimension. By induction $A_n = \mathcal{O}(T^n\,\mathrm{SU}(2))$, where
$$
  \dim T^n\,\mathrm{SU}(2) = 3 \cdot 2^n,
$$
and $A_n$ is a polynomial algebra over $A_0$ in $3\,(2^n - 1)$ variables. The brane tower for $\mathrm{SU}(2)$ is
$$
  A_0 \hookrightarrow A_1 \hookrightarrow A_2 \hookrightarrow \cdots
$$
where each embedding is the inclusion of the functions that do not depend on the new fibre coordinates. The dimension grows strictly at every step, so the tower does not stabilise.
