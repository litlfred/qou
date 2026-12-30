The operator $C$ commutes with $E$, $F$ and $K$. For $K$ this is clear, and for $E$ and $F$ it follows from the three relations. Write $u = K^{-1}$. By Step 1 of [the previous proof](#prf:jucys-murphy-sum-is-casimir), in blocks indexed by the basis of $V$,
$$
  C' = \begin{pmatrix} qC - q^{-1}hu & h^2F \\ qh^2uE & q^{-1}C + qhu \end{pmatrix}.
$$
From the definition of $C$ and from $h(EF - FE) = K - K^{-1}$,
$$
  h^2\,uFE = Cu - q - q^{-1}u^2, \qquad h^2\,uEF = Cu - q^{-1} - q\,u^2 ,
$$
and moreover $Fu = q^{-2}uF$, $Eu = q^2uE$. Now compute the four blocks of $C'^2 - (q + q^{-1})CC' + C^2 + h^2$.

*Upper left.* The product of the off-diagonal blocks is $h^2F \cdot qh^2uE = q^{-1}h^4\,uFE = q^{-1}h^2(Cu - q - q^{-1}u^2)$. The terms in $C^2$ cancel, the terms in $u^2$ are $q^{-2}h^2 - q^{-2}h^2 = 0$, the constants are $-h^2 + h^2 = 0$, and the coefficient of $Cu$ is
$$
  -2h + q^{-1}h^2 + (q + q^{-1})q^{-1}h = h\,(-2 + 1 - q^{-2} + 1 + q^{-2}) = 0 .
$$

*Lower right.* The product is $qh^2uE \cdot h^2F = qh^2(Cu - q^{-1} - qu^2)$. The terms in $C^2$ cancel, the terms in $u^2$ are $-q^2h^2 + q^2h^2 = 0$, the constants are $-h^2 + h^2 = 0$, and the coefficient of $Cu$ is $qh^2 + 2h - (q^2 + 1)h = h\,(q^2 - 1 + 2 - q^2 - 1) = 0$.

*Off-diagonal.* The terms with $C$ cancel, since the two diagonal coefficients of $C$ add to $q + q^{-1}$. What is left is $h^2(-q^{-1}h\,uF + qh\,Fu) = 0$ in the upper right and $qh^2(-q^{-1}h\,uEu + qh\,u^2E) = 0$ in the lower left.

*Second statement.* $C \otimes 1$ commutes with $C'$, because $C$ commutes with every entry of $C'$. So on $w \otimes v$ the quadratic equation becomes $C'^2 - (q + q^{-1})c_m\,C' + c_m^2 + h^2 = 0$. Finally $c_{m+1} + c_{m-1} = (q + q^{-1})\,c_m$ and $c_{m+1}\,c_{m-1} = c_m^2 + h^2$, both by expanding. $\square$
