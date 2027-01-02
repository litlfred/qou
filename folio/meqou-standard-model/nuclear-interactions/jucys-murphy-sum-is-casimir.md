*Let $R$ be a commutative ring, $q \in R$ a unit, $h = q - q^{-1}$, and let $V = R^2$ with basis $e_0, e_1$. Let $E, F, K$ act on $V$ by $Ee_1 = e_0$, $Ee_0 = 0$, $Fe_0 = e_1$, $Fe_1 = 0$, $K = \mathrm{diag}(q, q^{-1})$, and on $V^{\otimes n}$ through the coproduct*
$$
  \Delta E = E \otimes K + 1 \otimes E, \qquad \Delta F = F \otimes 1 + K^{-1} \otimes F, \qquad \Delta K = K \otimes K ,
$$
*with $E = F = 0$ and $K = 1$ on $V^{\otimes 0} = R$. Let $C_n = h^2FE + qK + q^{-1}K^{-1}$ on $V^{\otimes n}$. Let $\check R$ act on $V \otimes V$ by*
$$
  \check R(e_ie_i) = q\,e_ie_i, \qquad \check R(e_0e_1) = e_1e_0, \qquad \check R(e_1e_0) = e_0e_1 + h\,e_1e_0 ,
$$
*and let $\check R_j$ act on the factors $j, j+1$. Put $L_1 = 1$ on $V$ and $L_{j+1} = \check R_j\,(L_j \otimes 1)\,\check R_j$ on $V^{\otimes(j+1)}$. Then for every $n \ge 1$, with $L_j$ extended to $V^{\otimes n}$ by the identity on the later factors,*
$$
  (q^2 - 1)\,(L_1 + \dots + L_n) + 1 + q^{-2} = q^{\,n-1}\,C_n .
$$
*More precisely, for each $n \ge 1$,*
$$
  (q^2 - 1)\,L_n = q^{\,n-1}\,C_n - q^{\,n-2}\,C_{n-1} \otimes 1 .
$$

The $L_j$ are the multiplicative Jucys–Murphy elements. They are words in the braid generators. The right side is made of the quantum group. The two actions commute ([proposition](#meqou-foundations:prop:jimbo-braiding-commutes-with-coproducts), with the basis listed in the opposite order), so the identity places one operator in both algebras. Its value on a two-row shape is part (b) of [the content-sum proposition](#prop:two-row-content-spin-casimir). There it is an identity between two scalars, and [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality) is needed to read it as a statement about operators. Here no duality is used and $q$ can be any unit, also a root of unity. If $q^2 = 1$ the left side does not contain the $L_j$ any more, and the identity says only that $C_n = 2q^{n-1}$.
