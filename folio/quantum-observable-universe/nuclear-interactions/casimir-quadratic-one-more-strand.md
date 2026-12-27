*Let $R$ be a commutative ring, $q \in R$ a unit, $h = q - q^{-1}$. Let $E, F, K^{\pm1}$ act on an $R$-module $M$ with*
$$
  KE = q^2EK, \qquad KF = q^{-2}FK, \qquad h\,(EF - FE) = K - K^{-1},
$$
*and let $C = h^2FE + qK + q^{-1}K^{-1}$ on $M$. Let $C'$ be the same expression on $M \otimes V$, $V = R^2$, with the action and the coproduct of [the previous proposition](#prop:jucys-murphy-sum-is-casimir). Then*
$$
  C'^{\,2} - (q + q^{-1})\,(C \otimes 1)\,C' + C^2 \otimes 1 + h^2 = 0 .
$$

*For $m \in \mathbb{Z}$ put $c_m = q^{m+1} + q^{-(m+1)}$. If $w \in M$ satisfies $Cw = c_m w$, then*
$$
  (C' - c_{m+1})\,(C' - c_{m-1})\,(w \otimes v) = 0 \qquad (v \in V).
$$

The number $c_m$ is the value of $C$ on the module of highest weight $m$ ([proposition](#prop:two-row-content-spin-casimir), part (a)). The second statement is the rule $m \mapsto m \pm 1$ of Clebsch and Gordan for one more strand, stated for eigenvalues of the Casimir. It needs no decomposition into irreducible modules, so it holds at roots of unity and over any commutative ring. At $m = 0$ the second factor is $C' - c_{-1} = C' - 2$. This value belongs to no module of highest weight $\ge 0$ when $q$ is generic, and [the next proposition](#prop:casimir-polynomial-n-strands) removes it.
