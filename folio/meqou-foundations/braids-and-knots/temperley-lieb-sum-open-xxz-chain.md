*Let $R$ be a commutative ring with a unit $q$, and suppose $R$ contains elements $\Delta$, $\eta$, $\iota$ with*

$$
  2\Delta = q + q^{-1}, \qquad 2\eta = q - q^{-1}, \qquad \iota^2 = -1 .
$$

*Let $V = R^2$ with basis $e_+, e_-$, let $N \geq 1$, and let $e_k$, $1 \le k < N$, act on $V^{\otimes N}$ on the factors $k, k+1$ by zero on $e_+ \otimes e_+$ and $e_- \otimes e_-$ and by*

$$
  e_k\,(e_+ \otimes e_-) = q\, e_+ \otimes e_- - e_- \otimes e_+,
  \qquad
  e_k\,(e_- \otimes e_+) = q^{-1}\, e_- \otimes e_+ - e_+ \otimes e_- .
$$

*Let $\sigma^x_k, \sigma^y_k, \sigma^z_k$ be the Pauli operators on the factor $k$, with $\iota$ for the imaginary unit, and put*

$$
  H_{\mathrm{XXZ}} = \sum_{k=1}^{N-1} \bigl(\sigma^x_k \sigma^x_{k+1} + \sigma^y_k \sigma^y_{k+1} + \Delta\,\sigma^z_k \sigma^z_{k+1}\bigr).
$$

*Then:*

1. *The $e_k$ satisfy the Temperley–Lieb relations with loop weight $q + q^{-1}$: $e_k^2 = (q + q^{-1})e_k$, $e_k e_{k \pm 1} e_k = e_k$, and $e_k e_l = e_l e_k$ for $|k - l| \ge 2$.*
2. *Their sum is the open $\mathrm{XXZ}$ chain with a boundary term:*

$$
  -2\sum_{k=1}^{N-1} e_k
  = H_{\mathrm{XXZ}} - \Delta\,(N-1) - \eta\,\bigl(\sigma^z_1 - \sigma^z_N\bigr) .
$$

3. *The operator $H_{\mathrm{XXZ}} - \eta\,(\sigma^z_1 - \sigma^z_N)$ commutes with the action of $E$, $F$ and $K$ of $U_q(\mathfrak{sl}_2)$ on $V^{\otimes N}$ through the iterated coproduct.*

The ring $R$ need not contain $\tfrac12$. Over $\mathbb{C}$ the three elements exist for every $q \neq 0$, and $\Delta = \tfrac12(q + q^{-1})$ is the anisotropy of [the massive regime](#prop:aether-massive-regime).
