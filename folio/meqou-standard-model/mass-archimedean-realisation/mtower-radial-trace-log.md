*Let $q > 1$, $h = q - q^{-1}$, $[n]_q$ the symmetric $q$-integer, and $F(x) = h\sum_{m \ge 0}\ln(1 + x\,q^{-(2m+1)})$ for $x \ge 0$. For $0 \le x < q$ this is $F(x) = -\mathrm{Li}_2^q(-x)$, the product form of the $q$-dilogarithm on the disc $|x| < q$ ([the product form](#prop:mtower-product-form)); the items below use only the product $F$.*

1. *(Symmetric Jackson integral.) For $x \ge 0$, $F(x) = h\sum_{m\ge 0}\ln(1 + x\,q^{-(2m+1)})$ solves the symmetric $q$-difference equation*
$$
  F(qx) - F(x/q) = h\,\ln(1+x), \qquad F(0) = 0,
$$
*so $F$ is the symmetric Jackson integral of $\ln(1+t)/t$. A solution continuous at $0$ is unique, and its power-series coefficients are forced to be $(-1)^{n+1}/(n\,[n]_q)$.*
2. *(Nodes and weight.) The node $q^{-(2m+1)}$ is the geometric midpoint of the Jackson cell $[q^{-2m-2}, q^{-2m}]$, and (cell width)/(node) $= h$. The exponent $-1$ of the offset is the fixed point of the shifted Weyl action $\lambda \mapsto -\lambda - 2$ of $\mathfrak{sl}_2$, that is $-\rho$.*

3. *(Verma trace-log.) Let $K$ act on the weight spaces $m = 0, 1, 2, \dots$ of the Verma module $M(-\rho)$ of $U_q(\mathfrak{sl}_2)$ by $q^{-(2m+1)}$. Then*
$$
  F(x) = \frac{\mathrm{Tr}_{M(-\rho)}\ln(1 + xK)}{\mathrm{Tr}_{M(-\rho)}K}, \qquad h = \frac{1}{\mathrm{Tr}_{M(-\rho)}K}.
$$
4. *(Selection by bar covariance.) On the Verma module $M(\lambda)$, with $K$-weights $q^{\lambda - 2m}$, the $K$-normalised log-determinant $\mathrm{Tr}\ln(1+xK)/\mathrm{Tr}\,K$ is, for $|x|\,q^{\lambda} < 1$, the sum of the power series with $x^n$-coefficient $(-1)^{n+1}q^{(n-1)(\lambda+1)}/(n\,[n]_q)$. These coefficients are all invariant under $q \mapsto q^{-1}$ if and only if $\lambda = -1 = -\rho$. A framing prefactor $(1+q^2)^n q^{an+bw}$ makes its product with the Markov trace invariant under both Markov stabilisations at $z = q^3/(q^2+1)$ if and only if $a = -1$, $b = -2$, which is the framing $q^{-n-2w}$ of [the mass identity](#meqou-geometry-and-mass:def:mass-identity); its per-strand factor $(1+q^2)q^{a}$ is bar invariant if and only if $a = -1$.*

Items (1)–(4) are identities. What they show about the mass tower is conditional on one premise, the bar covariance of the slot functional, discussed in [the premise remark](#rem:mtower-radial-trace-log-premise).
