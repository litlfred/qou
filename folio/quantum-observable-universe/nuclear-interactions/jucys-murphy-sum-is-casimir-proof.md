Let $M$ be a module on which $E, F, K^{\pm1}$ act with $KE = q^2EK$ and $KF = q^{-2}FK$, and let $C = h^2FE + qK + q^{-1}K^{-1}$ on $M$. Write operators on $M \otimes V$ as $2 \times 2$ blocks of operators on $M$, indexed by the basis of $V$. Define
$$
  D_M = \begin{pmatrix} K + q^{-1}h^2FE & q^{-1}hF \\ hK^{-1}E & K^{-1} \end{pmatrix}.
$$

**Step 1: $(q^2 - 1)D_M = C' - q^{-1}\,C \otimes 1$, where $C'$ is the operator $C$ of $M \otimes V$.** By the coproduct,
$$
  E' = \begin{pmatrix} qE & 1 \\ 0 & q^{-1}E \end{pmatrix}, \quad
  F' = \begin{pmatrix} F & 0 \\ K^{-1} & F \end{pmatrix}, \quad
  K' = \begin{pmatrix} qK & 0 \\ 0 & q^{-1}K \end{pmatrix}.
$$
Multiplying out,
$$
  C' = h^2F'E' + qK' + q^{-1}K'^{-1} =
  \begin{pmatrix} qC - q^{-1}hK^{-1} & h^2F \\ (q^2-1)hK^{-1}E & q^{-1}C + (q^2-1)K^{-1} \end{pmatrix}.
$$
Subtract $q^{-1}C$ on the diagonal and use $q^2 - 1 = qh$. The upper left entry is $h(C - q^{-1}K^{-1}) = h(h^2FE + qK) = qh(K + q^{-1}h^2FE)$, and the other three entries are $qh$ times those of $D_M$.

**Step 2: $\check R\,(D_M \otimes 1)\,\check R = q\,D_{M \otimes V}$ on $M \otimes V \otimes V$, where $\check R$ acts on the last two factors.** Both sides are $4 \times 4$ matrices of operators on $M$. The left side is a product of three explicit matrices, the right side is the matrix $D$ built from $E', F', K'$ above. The matrix of $\check R$, in the order $e_0e_0, e_1e_0, e_0e_1, e_1e_1$, is
$$
  \check R = \begin{pmatrix} q & 0 & 0 & 0 \\ 0 & h & 1 & 0 \\ 0 & 1 & 0 & 0 \\ 0 & 0 & 0 & q \end{pmatrix},
$$
and $D_M \otimes 1$ has the block $D_M$ twice on the diagonal. The first diagonal entry on the left is $q^2(K + q^{-1}h^2FE)$. On the right it is $q$ times the first diagonal entry of $K' + q^{-1}h^2F'E'$, that is $q\,(qK + q^{-1}h^2 \cdot qFE)$, the same operator. The other fifteen entries are checked in the same way. The only relations used are $KE = q^2EK$, $KF = q^{-2}FK$ and $KK^{-1} = K^{-1}K = 1$.

**Step 3: $L_n = q^{n-1}D_{V^{\otimes(n-1)}}$.** For $n = 1$ the module is $R$ with $E = F = 0$ and $K = 1$, so $D_R$ is the identity of $V$, which is $L_1$. If the claim holds for $n$, then by Step 2
$$
  L_{n+1} = \check R_n(L_n \otimes 1)\check R_n = q^{n-1}\,\check R_n(D_{V^{\otimes(n-1)}} \otimes 1)\check R_n = q^{n}D_{V^{\otimes n}} .
$$

**Conclusion.** Steps 1 and 3 give $(q^2 - 1)L_n = q^{n-1}(C_n - q^{-1}C_{n-1} \otimes 1)$, the second formula. Sum it over $1, \dots, n$. The sum telescopes to $q^{n-1}C_n - q^{-1}C_0$, and $C_0 = q + q^{-1}$, so $q^{-1}C_0 = 1 + q^{-2}$. $\square$
