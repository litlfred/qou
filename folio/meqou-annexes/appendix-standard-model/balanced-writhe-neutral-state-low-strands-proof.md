*Item 1.* Sending every $T_i$ to $q$ respects the Hecke relation, since $q^2 = (q - q^{-1})\,q + 1$, so it is a one-dimensional representation of $H_n(q)$. It sends a braid word to $q$ raised to its writhe, the number of positive letters minus the number of negative ones. A braid in the kernel is sent to $1$, so $q^{\mathrm{writhe}} = 1$, and because $q$ has infinite order in $\mathbb{Z}[q, q^{-1}]$ the writhe is $0$. So the writhe condition in the definition is not an extra requirement. (Nor is purity: specialising $q \mapsto 1$ turns $H_n(q)$ into the group algebra of the symmetric group, where $T_i$ is the transposition $(i\; i+1)$, so a kernel braid has trivial permutation. This remark is not part of the proposition.)

*Item 2.* On two strands every braid is $\sigma_0^k$, where $k$ is the writhe of any word for it. By item 1 a braid in the kernel has $k = 0$. The class of $\sigma_0^0$ closes to two unlinked circles, which is split. (Without the kernel the same conclusion holds for the writhe alone: a pure non-split class is $\sigma_0^{2j}$ with $j \ne 0$, closing to $T(2, 2j)$ with linking number $j$, and its writhe $2j$ is not $0$.)

*Item 3.* The reduced Burau matrices
$$
  s_0 = \begin{pmatrix} -t & 1 \\ 0 & 1 \end{pmatrix}, \qquad
  s_1 = \begin{pmatrix} 1 & 0 \\ t & -t \end{pmatrix}
$$
satisfy the braid relation $s_0 s_1 s_0 = s_1 s_0 s_1$ and the quadratic relation $s_i^2 = (1 - t)\,s_i + t$ \cite{birman1974}. Take $t = q^{-2}$ and rescale, $T_i \mapsto q\,s_i$: the quadratic relation becomes $(q s_i)^2 = (q^2 - 1)\,s_i + 1 = (q - q^{-1})(q s_i) + 1$, the Hecke relation. So $T_i \mapsto q\,s_i$ is a representation of $H_3(q)$, and a braid in the Hecke kernel acts as the identity in it. The vertex $V = \sigma_0\sigma_1^{-1}$ maps to $s_0 s_1^{-1}$, since the two factors of $q$ cancel, and
$$
  s_0 s_1^{-1} = \begin{pmatrix} 1 - t & -t^{-1} \\ 1 & -t^{-1} \end{pmatrix}.
$$
Cubing, the bottom-right entry of $(s_0 s_1^{-1})^3 - 1$ is $-(t - 1)^2\, t^{-3}$. Over a domain this is non-zero as soon as $t \ne 1$, that is $q^2 \ne 1$, so $V^3$ is not in the Hecke kernel. 

*Item 4.* At generic $q$ the same is true for every non-trivial three-strand braid, not only for the N26 class: [the Hecke representation of $B_3$ is faithful](#meqou-foundations:prop:hecke-braid-three-faithful). Magnus and Peluso first proved that the reduced Burau representation of $B_3$ is faithful \cite{magnus-peluso1969}; the proof given in this paper does not use their theorem. So a braid of $B_3$ in the Hecke kernel is the trivial braid, and its closure is three unlinked circles. This link is split: it lies in a plane up to isotopy, and one circle can be lifted out of the plane and moved away from the other two.
