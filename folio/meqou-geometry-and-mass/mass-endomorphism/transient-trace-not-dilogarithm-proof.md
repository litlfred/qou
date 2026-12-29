A trace changes sign with the cycle and does not see where a centre sits. A dilogarithm on $(0,1]$ is always positive and does see where it is evaluated. Each item of the statement is one of these two contrasts. What needs proof is that $F$ is positive and strictly increasing on $(0,1]$.

*The series.* Put $c_n = 1/(n\,[n]_q)$. For $q > 1$ both kinds of $q$-integer satisfy $[n+1]_q = q\,[n]_q + p^n$ with $p = q^{-1}$ or $p = 1$, so $[n]_q$ increases with $n$ and starts at $[1]_q = 1$. Take $0 \le w < z \le 1$. The difference $F(z) - F(w)$ is the alternating sum of the terms
$$
  t_n = c_n\,(z^n - w^n) \ge 0 .
$$
These terms decrease. Indeed $(n+1)\,c_{n+1} \le n\,c_n$ because $[n]_q$ increases, and
$$
  n\,(z^{n+1} - w^{n+1}) \le (n+1)\,(z^n - w^n) .
$$
This last inequality says that $z^n/n$ grows more slowly in $z$ on $[0,1]$ the larger $n$ is. It follows by induction on $n$ from the recursion $z^{n+2} - w^{n+2} = (z+w)(z^{n+1} - w^{n+1}) - zw\,(z^n - w^n)$, since
$$
  (n+1)(z+w) - n\,zw = (n+2) - n(1-z)(1-w) - (1-z) - (1-w) \le n + 2 .
$$
An alternating sum with decreasing terms is at least its first term minus its second. So every partial sum from the second on satisfies
$$
  F_N(z) - F_N(w) \ge t_1 - t_2 = (z - w)\bigl(1 - c_2 (z+w)\bigr) .
$$
The right-hand side is positive, because $2 c_2 \le 1$ and $z + w < 2$, and it does not depend on $N$. The gap therefore survives in the limit, and $F(w) < F(z)$. With $w = 0$ this gives $F(z) > 0$.

*The product.* Put $p = q^{-1} < 1$. Every factor $(1 - p^k z)^{-1}$ is at least $1$ on $[0,1]$, so $\Phi_q(z) \ge 1 > 0$. Every factor increases with $z$. Keep the increase of the first factor and drop the others: the partial products satisfy $P_N(z)\,(1 - pz) \ge P_N(w)\,(1 - pw)$. With $P_N(w) \ge 1$ this gives $P_N(z) - P_N(w) \ge p\,(z - w)$ for every $N \ge 1$. Again the gap does not depend on $N$, and $\Phi_q$ is strictly increasing. The product converges for $|z| < q$, because $\sum_k p^k z$ converges and no factor vanishes there.

*Item 1.* An additive $f$ has $f(-\varrho) = -f(\varrho)$. The two values $F(z)$ and $F(z')$ are both positive, so they are not negatives of each other.

*Item 2.* On a jet level the transient trace at $p_i$ is the rank $d_i$ times the descended trace of the same cycle ([jet level](#prop:topological-mass-jet-level)). Equal ranks give equal transient traces, whatever the cycle is. If both equations held, then $F(z_i) = F(z_j)$, and $z_i = z_j$ because $F$ is strictly increasing. This contradicts $z_i \ne z_j$. $\blacksquare$
