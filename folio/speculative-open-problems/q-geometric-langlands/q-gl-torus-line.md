Let $T$ be a split torus with coordinates $x_i$, $i \in I$, over a commutative ring $R$, and let $q_i \in R$ be units. A module over the $q$-difference operators on $T$ is an $R$-module with commuting automorphisms $x_i$ and commuting operators $D_i$ such that
$$
  D_i\,x_i = x_i\,(q_i D_i + 1), \qquad D_i\,x_j = x_j\,D_i \quad (i \neq j) .
$$
Let $\sigma_j$ be the automorphism of the polynomial ring $R[s_i : i \in I]$ with $\sigma_j(s_j) = q_j s_j + 1$ and $\sigma_j(s_i) = s_i$ for $i \neq j$. The $\sigma_j$ commute, so the free abelian group $\mathbb{Z}^{(I)}$ acts on the affine space $\mathbb{A}^I$.

1. *Reading $D_i$ as $s_i$ is an equivalence from the modules over the $q$-difference operators on $T$ to the quasi-coherent sheaves on $[\mathbb{A}^I / \mathbb{Z}^{(I)}]$.*
2. *For units $a_i$ let $\mathcal{O}(a)$ be the line bundle given by $R[s_i]$ with $x_i\,p = a_i\,\sigma_i^{-1}(p)$. It represents the functor $N \mapsto \{ n \in N : x_i\,n = a_i\,n \text{ for all } i \}$. So it is the transform of the module $\delta_a$ of delta functions at the point $a \in T(R)$, and $\mathcal{O} = \mathcal{O}(1)$ is the transform of $\delta_1$.*
3. *Translation by $b \in T(R)$ corresponds to the tensor product with $\mathcal{O}(b)$.*

As in [rank one](#prop:q-gl-rank-one), this is the correspondence for $T$ on $\mathbb{P}^1$ with trivialisations at $0$ and $\infty$, in each degree. It holds for every choice of units $q_i$, so it includes $q_i = 1$ and roots of unity. At $q_i = 1$ it is the Mellin transform for $\mathcal{D}$-modules on $T$ \cite{laumon1996}.
