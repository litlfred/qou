Write a formal power series as $f(x) = \sum_{n \ge 0} a_n x^n$. Since $D_q x^n = [n]_q x^{n-1}$,

$$
  D_q f \;=\; \sum_{m \ge 0} [m+1]_q\, a_{m+1}\, x^m ,
$$

so $D_q f = f$ says exactly that $[m+1]_q\, a_{m+1} = a_m$ for every $m \ge 0$, and $f(0) = 1$ says $a_0 = 1$. When every $[m+1]_q$ is invertible, the recursion determines each coefficient from the previous one, $a_{m+1} = a_m / [m+1]_q$, so starting from $a_0 = 1$ there is exactly one solution, namely

$$
  a_n \;=\; \prod_{k=1}^{n} \frac{1}{[k]_q} \;=\; \frac{1}{[n]_q!} .
$$

Conversely these coefficients satisfy the recursion, because $[n+1]_q! = [n]_q!\,[n+1]_q$. This proves existence and uniqueness. A realisation of $\mathcal{H}_q$ in $R[\![x]\!]$ that intertwines $D_q$ and evaluation at $0$ sends $\exp_q$ to a solution of the same two equations, hence to this series. The identity $(q-1)[n]_q = q^n - 1$, a telescoping sum, shows that $D_q$ is the usual Jackson quotient when $q - 1$ is invertible.

For real $q > 1$ the $q$-integers $[n+1]_q = (q^{n+1} - 1)/(q - 1)$ are positive and tend to infinity, because $q^{n+1}$ does. The ratio of consecutive terms is $x / [n+1]_q$; once $[n+1]_q \ge 2\lvert x\rvert + 1$ its absolute value is at most $1/2$, so the terms are eventually dominated by a geometric series of ratio $1/2$ and the series converges. $\square$
