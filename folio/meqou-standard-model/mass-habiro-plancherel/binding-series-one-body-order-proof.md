The first condition makes $G$ a rational function. For a rational function the substitution $x \mapsto qx$ does not change degrees, so a polynomial factor $R$ between $G(x)$ and $G(qx)$ has no room to be anything but a constant. A constant $R$ then acts on the terms one at a time and singles out one of them.

*$G$ is rational.* By the Cayley–Hamilton theorem $M$ is a root of a monic polynomial, so $\sum_{j=0}^{d} a_j B_{n+j} = 0$ for all large $n$, with $a_d = 1$. Put $Q(x) = \sum_{i=0}^{d} a_{d-i}\,x^i$. The coefficient of $x^{n+d}$ in $Q\,G$ is this sum, so $Q\,G$ is a polynomial $P$, and $Q \ne 0$ because $Q(0) = 1$.

*$R$ is constant.* If $G = 0$ there is nothing to prove, so let $G \ne 0$. Then $P \ne 0$. Insert $G = P/Q$ into the $q$-difference equation:
$$
  P(qx)\,Q(x) = R(x)\,P(x)\,Q(qx) .
$$
Since $q \ne 0$, the polynomials $P(qx)$ and $P(x)$ have the same degree, and so do $Q(qx)$ and $Q(x)$. Comparing degrees on both sides gives $\deg R = 0$.

*One term remains.* Write $R = r$. The equation $G(qx) = r\,G(x)$ says $q^n B_n = r\,B_n$ for every $n$. If $B_k$ and $B_l$ are both non-zero, then $q^k = r = q^l$, and $k = l$ because $q$ is not a root of unity. $\blacksquare$
