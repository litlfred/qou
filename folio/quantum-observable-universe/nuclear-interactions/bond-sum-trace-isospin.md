*Let $R$ be a commutative ring and $q \in R$ a unit such that $q^a - 1$ is a unit for every integer $a \ne 0$. Let $\lambda$ be a Young shape with $n \ge 2$ boxes, $f$ its number of standard tableaux, $c(\lambda)$ the sum of the contents of its boxes, and $S_\lambda$ its seminormal module over the Hecke algebra $H_n(q)$, in which $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$. Let $r$ and $s$ be the numbers of standard tableaux with $2$ to the right of $1$ and below $1$.*

*(a) $r + s = f$ and $n(n-1)(r - s) = 2\,c(\lambda)\,f$.*

*(b) Let $B$ be a finite set, and for each $b \in B$ let $g_b$ be an invertible element of $H_n(q)$. Then*
$$
  2n(n-1)\,\operatorname{tr}_{S_\lambda}\Bigl(\sum_{b \in B} g_b\,\sigma_1\,g_b^{-1}\Bigr)
  = |B|\,f\,\bigl(n(n-1)(q - q^{-1}) + 2(q + q^{-1})\,c(\lambda)\bigr) .
$$

*(c) If $\lambda = (a, b)$ has at most two rows and $T = (a - b)/2$, then $4c(\lambda) = 4T(T+1) + n(n-4)$. So if $2$, $n(n-1)$ and $f$ are units in $R$, the mean of the operator in (b) over $S_\lambda$, its trace divided by $f$, is*
$$
  \frac{|B|}{2}\,(q - q^{-1}) + \frac{|B|\,(q + q^{-1})}{n(n-1)}\Bigl(T(T+1) + \frac{n(n-4)}{4}\Bigr).
$$

Part (a) is Frobenius's formula for the character of a transposition [@fulton-harris1991]. Read each $b \in B$ as a bond between two strands, and $g_b\sigma_1g_b^{-1}$ as a crossing of these two strands. Then the mean depends on the bonds only through their number, and it contains the isospin Casimir with the factor $|B|(q + q^{-1})/(n(n-1))$. If each strand is in at most $z$ bonds, then $2|B| \le zn$, and this factor is at most $z(q + q^{-1})/(2(n-1))$ for $q > 0$. So it falls at least as fast as $1/n$, and like $1/n$ if $|B|$ is proportional to $n$. If there is one bond for each pair of strands, then $|B| = n(n-1)/2$ and the factor is $(q + q^{-1})/2$, which does not depend on $n$. [The full twist](#prop:full-twist-two-row-isospin), which also involves all pairs, behaves in the same way: there $T(T+1)$ stands in the exponent of $q$, with a coefficient that does not depend on $n$. The result is about the mean over the module. A sum of crossings over some of the pairs is in general not a scalar on $S_\lambda$, and the proposition does not say that a nuclear energy is such a sum.
