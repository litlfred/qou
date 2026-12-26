Item 1 is a congruence check modulo $4$ and modulo $3$. Modulo $4$, the expression $5d^3 + 7d^5$ is $d^3(1 + 3d^2)$; for $d$ odd, $3d^2 \equiv 3$, so the factor $1 + 3d^2$ is divisible by $4$, and for $d$ even, $d^3$ is. Modulo $3$ it is $2d^3 + d^5 = d^3(2 + d^2)$, and $d^2 \equiv 1$ whenever $3 \nmid d$. Summing over divisors keeps divisibility, so the coefficients of $a_6$ are integers and the curve is defined over $\mathbb{Z}[[q]]$.

For item 2 use the standard invariants of a Weierstrass curve. With $a_1 = 1$ and $a_2 = a_3 = 0$ we have $b_2 = 1$, $b_4 = 2a_4$, $b_6 = 4a_6$ and $b_8 = a_6 - a_4^2$, so

$$
c_4 = b_2^2 - 24 b_4 = 1 - 48 a_4, \qquad c_6 = -b_2^3 + 36 b_2 b_4 - 216 b_6 = -1 + 72 a_4 - 864 a_6 .
$$

Compare coefficients of $q^n$ for $n \ge 1$. In $c_4$ it is $-48 \cdot (-5\sigma_3(n)) = 240\,\sigma_3(n)$, so $c_4 = E_4$. In $c_6$ it is $72 \cdot (-5\sigma_3(n)) + 72\,(5\sigma_3(n) + 7\sigma_5(n)) = 504\,\sigma_5(n)$. The $\sigma_3$ terms cancel, which is why $a_6$ carries the combination $5\sigma_3 + 7\sigma_5$. So $c_6 = -1 + 504 \sum \sigma_5(n) q^n = -E_6$.

For item 3, both $a_4$ and $a_6$ are divisible by $q$, so $a_4 = qA$ and $a_6 = qB$. Here

$$
\Delta = -b_2^2 b_8 - 8 b_4^3 - 27 b_6^2 + 9 b_2 b_4 b_6 = -(a_6 - a_4^2) - 64 a_4^3 - 432 a_6^2 + 72 a_4 a_6 ,
$$

whose only term linear in $(a_4, a_6)$ is $-a_6$. Every other term carries $q^2$, so $\Delta = q(-B + qR)$ for a power series $R$. The constant coefficient of $B$ is the $q^1$ coefficient of $a_6$, namely $-(5 + 7)/12 = -1$, so the $q^1$ coefficient of $\Delta$ is $1$ and its constant coefficient is $0$.

Item 4 is the constant term: $a_4$ and $a_6$ vanish at $q = 0$, leaving $y^2 + xy = x^3$, whose discriminant is zero because the curve has a node at the origin.

For item 5, the nodal cubic is a rational curve whose smooth locus is a copy of the multiplicative group. Substituting $x = t/(1-t)^2$, $y = t^2/(1-t)^3$ and clearing the unit $(1-t)^6$ turns $y^2 + xy = x^3$ into a polynomial identity in $t$. Differentiating $x(t)$ by the quotient rule gives $t\,x'(t) = t(1+t)/(1-t)^3$, which equals $2y + x$; so $dx/(2y + x) = dt/t$.

The last item is the algebraic half of the statement that the period of the elliptic family on its vanishing cycle is the period $\oint dt/t$ of the multiplicative group. The value $2\pi i$ of that period is analytic and is not part of the statement, and nothing here identifies the Hecke parameter with the Tate nome.
