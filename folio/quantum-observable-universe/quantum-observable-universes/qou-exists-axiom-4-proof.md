**Proof.** The form $\epsilon(v, w)$ is the determinant of the $2 \times 2$ matrix with columns $v$ and $w$. Every claim is then a property of the determinant that holds by a polynomial identity, so it is valid over any commutative ring, with no division and no choice of field. The key one is multiplicativity: applying $g$ to both columns multiplies the determinant by $\det g$.

*Alternating.* $\epsilon(v, v) = v_0 v_1 - v_1 v_0 = 0$ by commutativity of $R$. An alternating bilinear form vanishes on the symmetric tensors, which is what lets it be read as a map on $\Lambda^2 V$.

*Normalised.* For $e_0 = (1, 0)$ and $e_1 = (0, 1)$, $\epsilon(e_0, e_1) = 1 \cdot 1 - 0 \cdot 0 = 1$. So $\epsilon$ is not zero, and on $\Lambda^2 V$, which is free of rank one on $e_0 \wedge e_1$, it is the isomorphism onto $R$.

*Scaling by the determinant.* For any $2 \times 2$ matrix $g$, expanding both sides gives
$$
\epsilon(gv, gw) = (g_{00} g_{11} - g_{01} g_{10})\,(v_0 w_1 - v_1 w_0) = \det(g)\, \epsilon(v, w):
$$
the cross terms in $g_{00}g_{10}$ and $g_{01}g_{11}$ cancel in pairs, and what survives factors as the product of the two determinants.

*Invariance.* For $g \in \mathrm{SL}_2(R)$ the factor $\det g$ is $1$, so $\epsilon(gv, gw) = \epsilon(v, w)$, that is $\epsilon \circ \Lambda^2(g) = \epsilon$.

The three properties are `volumeForm_self`, `volumeForm_basis` and `volumeForm_mulVec` (the last closed by `ring` after expanding the matrix–vector products); `exists_axiom_4_volume` rewrites with the scaling identity and $\det g = 1$, and `exists_axiom_4_volume_statement` conjoins the three. $\square$
