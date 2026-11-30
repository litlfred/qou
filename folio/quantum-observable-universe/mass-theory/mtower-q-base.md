*Let $q > 1$, $h = q - q^{-1}$ and $[n]_q = (q^n - q^{-n})/(q - q^{-1})$.*

1. *For $n \ge 1$,*
$$
  \frac{1}{n\,[n]_q} = \frac{h}{n}\sum_{m \ge 0} q^{-(2m+1)n}.
$$
2. *The radial weights $q^{-(2m+1)}$, $m \ge 0$, sum to $1/h$.*
3. *The convention-D Markov parameter satisfies $z = q - 1/[2]_q = q^3/(q^2+1)$.*
4. *(Symmetric Jackson integral.) For $x \ge 0$, $F(x) = h\sum_{m\ge 0}\ln(1 + x\,q^{-(2m+1)})$ solves the symmetric $q$-difference equation*
$$
  F(qx) - F(x/q) = h\,\ln(1+x), \qquad F(0) = 0,
$$
*so $F$ is the symmetric Jackson integral of $\ln(1+t)/t$. A solution continuous at $0$ is unique, and its power-series coefficients are forced to be $(-1)^{n+1}/(n\,[n]_q)$.*
5. *(Nodes and weight.) The node $q^{-(2m+1)}$ is the geometric midpoint of the Jackson cell $[q^{-2m-2}, q^{-2m}]$, and (cell width)/(node) $= h$. The exponent $-1$ of the offset is the fixed point of the shifted Weyl action $\lambda \mapsto -\lambda - 2$ of $\mathfrak{sl}_2$, that is $-\rho$.*

Summing (1) over $n$ first gives the product form

$$
  -\mathrm{Li}_2^q(-x) = h \sum_{m \ge 0} \ln\bigl(1 + x\,q^{-(2m+1)}\bigr),
$$

so $-\mathrm{Li}_2^q(-x)$ is $h$ times the logarithm of a $q$-exponential. By (2), $h$ is the reciprocal of the total radial weight. Writing $K = q^{-(2m+1)}$ on the levels $m \ge 0$ of the Verma module $M(-\rho)$, the product form is the $K$-normalised log-determinant

$$
  -\mathrm{Li}_2^q(-x) = \frac{\mathrm{Tr}_{M(-\rho)}\ln(1 + xK)}{\mathrm{Tr}_{M(-\rho)}K}.
$$

These statements use the symmetric $q$-integer $[n]_q$; the identification is the *symmetric* Jackson integral. Two other readings are refuted. The Woronowicz Haar state of $SU_q(2)$ has coefficients $q^j/(j\,[j+1]_q) \ne 1/(j\,[j]_q)$, so it gives a different functional. The plain (non-symmetric) Jackson integral gives $q^{-1}F(qx)$. The quantum pentagon identity cannot be applied to adjacent Hecke letters either: the trivial character $\sigma_i \mapsto q$ forces any $q$-Weyl relation $X_1X_0 = r\,X_0X_1$ between them to have $r = 1$. The value of $z$ in (3) is the point where the Markov weights are the $U_q(\mathfrak{sl}_2)$ quantum dimensions (quantum Schur–Weyl duality \cite{jimbo1986}).
