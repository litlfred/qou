*Let $q > 1$, $h = q - q^{-1}$, $[n]_q$ the symmetric $q$-integer, and $F(x) = h\sum_{m \ge 0}\ln(1 + x\,q^{-(2m+1)})$ for $x \ge 0$. For $0 \le x < q$ this is $F(x) = -\mathrm{Li}_2^q(-x)$, the product form of the $q$-dilogarithm on the disc $|x| < q$ ([the product form](#meqou-geometry-and-mass:prop:q-dilogarithm-product-form)); the items below use only the product $F$.*

1. *(Symmetric Jackson integral.) For $x \ge 0$, $F(x) = h\sum_{m\ge 0}\ln(1 + x\,q^{-(2m+1)})$ solves the symmetric $q$-difference equation*
$$
  F(qx) - F(x/q) = h\,\ln(1+x), \qquad F(0) = 0,
$$
*so $F$ is the symmetric Jackson integral of $\ln(1+t)/t$. A solution $G$ with $G(0) = 0$ that is continuous at $0$ from the right equals $F$ on $x \ge 0$. For $n \ge 1$, the coefficient equation $a_n(q^n - q^{-n}) = h\,c_n$, with $c_n = (-1)^{n+1}/n$ the coefficients of $\ln(1+x)$, has the unique solution $a_n = c_n\,h/(q^n - q^{-n}) = c_n/[n]_q$.*
2. *(Verma trace-log.) Let $K$ act on the weight spaces $m = 0, 1, 2, \dots$ of the Verma module $M(-\rho)$ of $U_q(\mathfrak{sl}_2)$ by $q^{-(2m+1)}$. Then*
$$
  F(x) = \frac{\mathrm{Tr}_{M(-\rho)}\ln(1 + xK)}{\mathrm{Tr}_{M(-\rho)}K}, \qquad h = \frac{1}{\mathrm{Tr}_{M(-\rho)}K}.
$$

The proposition consists of these identities. What they show about the mass tower is conditional on one premise, the bar covariance of the slot functional, discussed in [the premise remark](#rem:mtower-radial-trace-log-premise); the selection of $\lambda$ and of the framing is [the bar and framing selection](#prop:mtower-verma-bar-and-framing-selection), and the nodes of the Jackson cells are described in [the node remark](#rem:mtower-jackson-nodes-and-dot-action).
