The first condition makes $G$ a rational function, so $G$ has finitely many poles. The second condition moves the poles by the factor $q$ and allows no cancellation, so a single pole would create infinitely many. Hence $G$ has no poles, and a comparison of degrees leaves one term. The argument below says this with polynomials, so it needs no analysis.

*$G$ is rational.* By the Cayley–Hamilton theorem $M$ is a root of a monic polynomial, so $\sum_{j=0}^{d} a_j B_{n+j} = 0$ for all large $n$, with $a_d = 1$. Put $Q(x) = \sum_{i=0}^{d} a_{d-i}\,x^i$. The coefficient of $x^{n+d}$ in $Q\,G$ is this sum, so $Q\,G$ is a polynomial $P$. Cancel the greatest common divisor, so that $P$ and $Q$ are coprime. Then $Q(0) \ne 0$: otherwise $P(0) = Q(0)\,G(0) = 0$ as well, and $x$ would divide both.

*The denominator is constant.* Insert $G = P/Q$ into the $q$-difference equation:
$$
  P(qx)\,Q(x) = R(x)\,P(x)\,Q(qx) .
$$
The polynomials $P(qx)$ and $Q(qx)$ are coprime, because $x \mapsto qx$ is an automorphism of $K[x]$. So $Q(qx)$ divides $Q(x)$. Both have the same degree, so $Q(x) = u\,Q(qx)$ with a constant $u$. At $x = 0$ this gives $u = 1$. For the coefficients it says $Q_k = q^k Q_k$, and $q^k \ne 1$ for $k \ge 1$. Therefore $Q$ is constant.

*One term remains.* Now $G$ is a polynomial. If $G = 0$ there is nothing to prove. Otherwise $G(qx)$ and $G(x)$ have the same degree, so $R$ is a constant $r$, and $q^n B_n = r\,B_n$ for every $n$. If $B_k$ and $B_l$ are both non-zero, then $q^k = r = q^l$, and $k = l$ because $q$ is not a root of unity. $\blacksquare$
