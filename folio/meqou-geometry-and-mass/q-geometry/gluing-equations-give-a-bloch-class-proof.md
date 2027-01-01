The equations say how the units $1 - z_j$ depend on the units $z_j$. If this dependence is symmetric, all terms in $\sum_j z_j\wedge(1 - z_j)$ cancel in pairs.

Write the group $F^\times$ additively, and let $u_j$ and $v_j$ be the elements $z_j$ and $1 - z_j$ in it. The equations are
$$
  Au + Bv = 0
$$
for the columns $u = (u_j)$ and $v = (v_j)$. Let $d = \det B$, and let $C$ be the adjugate matrix of $B$, so that $CB = BC = d$. Multiplying by $C$ gives $d\,v = -CA\,u$.

*The matrix $CA$ is symmetric if $d \ne 0$.* From $B^{\mathsf T}C^{\mathsf T} = d$ we get
$$
  d\,CA = CA\,B^{\mathsf T}C^{\mathsf T} = C\,(AB^{\mathsf T})\,C^{\mathsf T},
$$
and the right side is symmetric because $AB^{\mathsf T}$ is. The entries are integers, so $d$ can be cancelled.

*The class.* If $d = 0$ there is nothing to prove. Otherwise the map $\delta[z] = z\wedge(1 - z)$ gives
$$
  \delta\Bigl(d\sum_j[z_j]\Bigr) = \sum_j u_j\wedge d\,v_j = -\sum_{j,l}(CA)_{jl}\;u_j\wedge u_l .
$$
The terms with $j = l$ are zero. The terms $(j, l)$ and $(l, j)$ cancel, because $CA$ is symmetric and $u_l\wedge u_j = -u_j\wedge u_l$. So the sum is $0$, and $d\sum_j[z_j]$ is in the kernel of $\delta$, which is $\mathcal B(F)$. $\square$
