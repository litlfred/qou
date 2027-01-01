*Define polynomials $c_n \in \mathbb{Z}[q]$ by $c_0 = 1$ and*
$$
  c_{n+1} = \bigl(1 + (q-1)\,q^n + (q-1)\,q^{2n}\bigr)\,c_n \qquad (n \ge 0) .
$$
*Then $c_n \ne 0$ and $\deg_q c_n = n^2$ for every $n \ge 0$.*

Let $L_{\mathcal{K}} = (q^2x - 1)\sigma^2 - (q-1)\sigma - (q-1)$ be [the operator of the binding $q$-lift recurrence](#prop:binding-genfun-qdifference), with $\sigma x = qx$. The series $f = \sum_{n \ge 0} c_n x^{-n}$ is the unique solution of
$$
  L_{\mathcal{K}}\, f = q^2 x
$$
in formal power series in $x^{-1}$: the coefficient of $x$ gives $c_0 = 1$, and the coefficient of $x^{-n}$ is the recursion, multiplied by $q^{-2n}$. The homogeneous equation $L_{\mathcal{K}} f = 0$ has no solution of this form except $0$, since its coefficient of $x$ is $q^2c_0$. This agrees with the slope $\tfrac12$ of $L_{\mathcal{K}}$ at infinity.

For a real number $q > 1$ the ratio $c_{n+1}/c_n$ grows like $(q-1)q^{2n}$, so the series $f$ diverges for every finite $x \ne 0$. Up to a factor exponential in $n$, $c_n$ grows like $q^{n^2}$. This is the growth of a $q$-Gevrey series, and $f$ needs a $q$-analogue of Borel summation. The factor in the recursion is $R(q^n)$, where $R(x) = 1 + (q-1)x + (q-1)x^2$ is the kernel in the relation $G(qx) = R(x)\,G(x)$ for the generating function $G(x) = \sum_m b_m x^m$ of the normalised terms, with $[m+2]_q b_{m+2} = b_{m+1} + b_m$ and $b_0 = b_1 = 1$. So $c_n = G(q^n)/G(1)$ wherever $G$ converges and $G(1) \ne 0$.
