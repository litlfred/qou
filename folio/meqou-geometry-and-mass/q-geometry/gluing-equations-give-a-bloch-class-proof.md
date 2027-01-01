The equations say how the units $1 - z_j$ depend on the units $z_j$. If this dependence is symmetric, it is [a charge form](#prop:charge-form-gives-a-bloch-class) with one line for each shape.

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

*The class.* If $d = 0$ there is nothing to prove. Otherwise take one line for each $z_j$, with $\ell_{jk} = \delta_{jk}$, the multiplicity $s_j = d$ for all tiles, and the form $-CA$, which is symmetric. The equation of the line $k$ is $d\,v_k = -\sum_j(CA)_{kj}u_j$, and it holds. So $\sum_jd\,[z_j]$ is in $\mathcal B(F)$ by [part (a) for charge forms](#prop:charge-form-gives-a-bloch-class). $\square$
