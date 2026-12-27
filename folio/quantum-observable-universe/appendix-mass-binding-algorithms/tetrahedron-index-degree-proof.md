*(c)* The $n$-th term of $I(m,e)$ is $t^{\,n(n+1) - (2n+e)m}$ times a series in $q = t^2$, and $n(n+1) - 2nm$ is even.

*(b)* Let $m \le 0 \le e$. Then $m_+ = 0$, $(-e)_+ = 0$ and $\max(0,m,-e) = 0$, so $d(m,e) = -me$. The $n$-th term starts at $t^{\,n(n+1) - 2nm - em}$. For $n = 0$ this is $t^{-em}$, with coefficient $1$. For $n \ge 1$ the exponent is larger, because $n(n+1) - 2nm > 0$. So nothing lies below $t^{-em}$, and the coefficient there is $1$.

*(a)* All terms of $d$ are non-negative. On the first cone the claim was just proved. Use the [symmetry](#prop:tetrahedron-index-triality) $I(m,e) = (-t)^{-e} I(e,-e-m)$ for the others.

If $e \le 0$ and $e + m \le 0$, then $(e,-e-m)$ lies in the first cone. So $I(e,-e-m)$ starts at $t^{\,e(e+m)}$ or later, and $I(m,e)$ at $t^{\,e(e+m) - e}$ or later. Here $d(m,e) = e(e+m) - e$.

If $m \ge 0$ and $e + m \ge 0$, use the symmetry twice: $I(m,e) = (-t)^{-e}(-t)^{e+m} I(-e-m, m) = (-t)^{m} I(-e-m,m)$. The point $(-e-m,m)$ lies in the first cone, so $I(m,e)$ starts at $t^{\,m(m+e) + m}$ or later. Here $d(m,e) = m(m+e) + m$. $\square$
