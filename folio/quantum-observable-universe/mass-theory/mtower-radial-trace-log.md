*Let $q > 1$, $h = q - q^{-1}$, $[n]_q$ the symmetric $q$-integer, and $F(x) = h\sum_{m \ge 0}\ln(1 + x\,q^{-(2m+1)}) = -\mathrm{Li}_2^q(-x)$ ([the $q$-base proposition](#prop:mtower-q-base)).*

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

The statement depends on the symmetric $q$-integer: the identification is with the *symmetric* Jackson integral. Two other readings are refuted. The Woronowicz Haar state of $SU_q(2)$ has coefficients $q^j/(j\,[j+1]_q) \ne 1/(j\,[j]_q)$, so it gives a different functional. The plain (non-symmetric) Jackson integral gives $q^{-1}F(qx)$. The quantum pentagon identity cannot be applied to adjacent Hecke letters either: the trivial character $\sigma_i \mapsto q$ forces any $q$-Weyl relation $X_1X_0 = r\,X_0X_1$ between them to have $r = 1$.
