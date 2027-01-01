*Let $R$ be a commutative ring and $q \in R$ a unit. For $m \ge 0$ let $[m]_q = q^{m-1} + q^{m-3} + \dots + q^{1-m}$. Let $s \in R$ with $s\,[2]_q = 1$.*

*(a) Let $w_0, w_1, w_2, \dots$ be elements of $R$ and put $y(n, m) = s^n w_m$. Assume that for all $n, m \ge 0$*
$$
  y(n, 0) = y(n+1, 1), \qquad y(n, m+1) = y(n+1, m+2) + y(n+1, m) .
$$
*Then $w_m = w_0\,[m+1]_q$ for all $m \ge 0$. Conversely, $w_m = [m+1]_q$ satisfies the assumption.*

*(b) Let $R$ be a field, and let $q - q^{-1}$ and $q + q^{-1}$ be different from zero. Then for every $n \ge 0$, with $\binom{n}{-1} = 0$,*
$$
  \sum_{0 \le k \le n/2} \left(\binom{n}{k} - \binom{n}{k-1}\right) \frac{[n - 2k + 1]_q}{[2]_q^{\,n}} = 1 .
$$

Read $y(n, m)$ as the weight of the shape $\lambda = (n-k, k)$ with $m = n - 2k$ in a trace on $n$ strands, $\operatorname{tr}_n = \sum_\lambda y_\lambda \chi^\lambda$, where only shapes with at most two rows occur. By the branching rule, the traces for $n$ and $n + 1$ strands agree on $n$ strands if the weight of a shape is the sum of the weights of the shapes with one more box, and only then if the characters $\chi^\lambda$ are linearly independent. Within two rows, a shape with equal rows can grow only in its first row. These are the two equations of (a). For shapes only the pairs with $m \le n$ and $n - m$ even occur. This is enough: the equation for $(n, m)$ is $s^n$ times a relation between the $w$'s alone, $s$ is a unit, and every $m$ occurs for some $n$. The other assumption, that a weight depends on $n$ only through the factor $s^n$ with $s = 1/[2]_q$, is a real restriction on the trace. With it, only one constant is free. The number of standard tableaux of $(n-k, k)$ is the difference of binomials in (b), so (b) says that with $w_0 = 1$ the trace of the identity is $1$ for every $n$. For $n = 3$ the weights are $[4]_q/[2]_q^3$ and $1/[2]_q^2$, as in [the weights of the Jones-normalised trace on three strands](#meqou-geometry-and-mass:prop:h3-markov-wenzl-weights). That the quantum dimensions satisfy the branching equations is already [a proposition](#meqou-geometry-and-mass:prop:markov-branching-three-term), and the sum in (b) is stated in [the remark on the trace radical](#meqou-geometry-and-mass:rem:hecke-radical-is-temperley-lieb). New here is that no other weights are possible, and the written proof of (b).
